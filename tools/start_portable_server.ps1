$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $PSScriptRoot
$jdk = Join-Path $root 'portable-tools\jdk25'
$java = Join-Path $jdk 'bin\java.exe'
$maven = Join-Path $root 'portable-tools\maven\bin\mvn.cmd'
$build = Join-Path $root 'build.bat'
$dist = Join-Path $root 'build\dist'

$servers = @(
    @{ Name = 'LoginServer'; MainClass = 'com.aionemu.loginserver.LoginServer'; File = 'start-login.bat'; Ports = @(2106, 9014); Wait = 60 },
    @{ Name = 'ChatServer';  MainClass = 'com.aionemu.chatserver.ChatServer';  File = 'start-chat.bat';  Ports = @(9021, 10241); Wait = 60 },
    @{ Name = 'GameServer';  MainClass = 'com.aionemu.gameserver.GameServer';   File = 'start-game.bat';  Ports = @(7777); Wait = 180 }
)

foreach ($required in @($java, $build)) {
    if (-not (Test-Path -LiteralPath $required)) {
        Write-Error "Required file is missing: $required"
        exit 1
    }
}

function Test-LocalTcpPort([int]$Port) {
    $client = [System.Net.Sockets.TcpClient]::new()
    try {
        $client.Connect('127.0.0.1', $Port)
        return $true
    }
    catch {
        return $false
    }
    finally {
        $client.Dispose()
    }
}

function Get-ServerProcess([string]$MainClass) {
    $javaPath = [System.IO.Path]::GetFullPath($java)
    return Get-CimInstance -ClassName Win32_Process | Where-Object {
        $_.ExecutablePath -and
        ([System.IO.Path]::GetFullPath($_.ExecutablePath) -ieq $javaPath) -and
        $_.CommandLine -and
        $_.CommandLine.Contains($MainClass)
    } | Select-Object -First 1
}

function Get-PortOwners([int]$Port) {
    return @(Get-NetTCPConnection -State Listen -LocalPort $Port -ErrorAction SilentlyContinue |
        Select-Object -ExpandProperty OwningProcess -Unique)
}

if (-not (Test-LocalTcpPort 3306)) {
    Write-Error 'MariaDB is not accepting connections on 127.0.0.1:3306. Start the existing MariaDB service, then retry.'
    exit 1
}

Write-Host 'Using the existing MariaDB on 127.0.0.1:3306; no database setup or changes will be made.'
Write-Host 'Using the JDK 25 bundled in this folder.'

$activeServers = @($servers | Where-Object { Get-ServerProcess $_.MainClass })
$launchers = @($servers | ForEach-Object { Join-Path $dist $_.File })
$missingLaunchers = @($launchers | Where-Object { -not (Test-Path -LiteralPath $_) })
$loginSource = Join-Path $root 'AL-Login\src\com\aionemu\loginserver\PingPongThread.java'
$loginJar = Join-Path $dist 'AL-Login\AL-Login-8.0-SNAPSHOT.jar'
$loginSourceNewer = (Test-Path -LiteralPath $loginSource) -and
    (Test-Path -LiteralPath $loginJar) -and
    ((Get-Item -LiteralPath $loginSource).LastWriteTimeUtc -gt (Get-Item -LiteralPath $loginJar).LastWriteTimeUtc)
$needsBuild = ($missingLaunchers.Count -gt 0) -or $loginSourceNewer

if ($needsBuild) {
    if ($activeServers.Count -gt 0) {
        Write-Host 'A server is running and source changes are pending; skipping build to keep the running files untouched.'
        Write-Host 'After stopping all three Aion servers, run this launcher again to rebuild and apply the source fix.'
    }
    else {
        if (-not (Test-Path -LiteralPath $maven)) {
            Write-Error "Bundled Maven is missing: $maven"
            exit 1
        }

        $env:JAVA_HOME = $jdk
        $env:PATH = "$($env:JAVA_HOME)\bin;$env:PATH"
        Write-Host 'Server files are missing or LoginServer source changed. Building with the bundled Maven and JDK 25...'
        Push-Location $root
        try {
            & $build 'nopause'
            if ($LASTEXITCODE -ne 0) {
                Write-Error "Build failed with exit code $LASTEXITCODE."
                exit $LASTEXITCODE
            }
        }
        finally {
            Pop-Location
        }
    }
}
elseif ($activeServers.Count -gt 0) {
    Write-Host 'At least one Aion server is already running; skipping build to keep its files untouched.'
}
else {
    Write-Host 'Using the existing built server files; no compilation is needed.'
}

foreach ($server in $servers) {
    $process = Get-ServerProcess $server.MainClass
    if ($process) {
        Write-Host "$($server.Name) is already running (PID $($process.ProcessId))."
    }
    else {
        $occupied = @()
        foreach ($port in $server.Ports) {
            foreach ($owner in (Get-PortOwners $port)) {
                if ($owner) {
                    $occupied += "$port (PID $owner)"
                }
            }
        }
        if ($occupied.Count -gt 0) {
            Write-Error "$($server.Name) needs local port(s) $($server.Ports -join ', '), already used by another process: $($occupied -join '; ')."
            exit 1
        }

        $launcher = Join-Path $dist $server.File
        if (-not (Test-Path -LiteralPath $launcher)) {
            Write-Error "Generated launcher is missing after build: $launcher"
            exit 1
        }
        $arguments = '/k call "' + $launcher + '"'
        Start-Process -FilePath $env:ComSpec -ArgumentList $arguments -WorkingDirectory $dist -WindowStyle Normal | Out-Null
        Write-Host "Started $($server.Name); waiting for ports $($server.Ports -join ', ')."
    }

    $deadline = [DateTime]::UtcNow.AddSeconds($server.Wait)
    $ready = $false
    while ([DateTime]::UtcNow -lt $deadline) {
        $ready = $true
        foreach ($port in $server.Ports) {
            if (-not (Test-LocalTcpPort $port)) {
                $ready = $false
                break
            }
        }
        if ($ready) {
            break
        }
        Start-Sleep -Seconds 2
    }

    if (-not $ready) {
        Write-Error "$($server.Name) did not open all expected ports ($($server.Ports -join ', ')) within $($server.Wait) seconds. Its console is left open for details."
        exit 1
    }
    Write-Host "$($server.Name) is listening on port(s) $($server.Ports -join ', ')."
}

Write-Host 'LoginServer, ChatServer, and GameServer are running.'
