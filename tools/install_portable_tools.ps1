Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$toolDirectory = Join-Path (Split-Path -Parent $PSScriptRoot) 'portable-tools'
[void](New-Item -ItemType Directory -Path $toolDirectory -Force)
$toolDirectory = (Resolve-Path -LiteralPath $toolDirectory).Path

function Install-PortableArchive {
    param(
        [string] $Folder,
        [string] $Executable,
        [string] $Uri,
        [string] $Algorithm,
        [string] $Checksum
    )

    $destination = Join-Path $toolDirectory $Folder
    if (Test-Path -LiteralPath (Join-Path $destination $Executable) -PathType Leaf) {
        Write-Host "$Folder is already installed."
        return
    }
    if (Test-Path -LiteralPath $destination) {
        throw "$destination exists without $Executable. Move it out of the way before retrying."
    }

    $staging = Join-Path $toolDirectory ('.install-' + [guid]::NewGuid().ToString('N'))
    [void](New-Item -ItemType Directory -Path $staging)
    try {
        $archive = Join-Path $staging 'package.zip'
        Write-Host "Downloading $Folder..."
        Invoke-WebRequest -UseBasicParsing -Uri $Uri -OutFile $archive
        if ((Get-FileHash -LiteralPath $archive -Algorithm $Algorithm).Hash -ne $Checksum) {
            throw "Checksum mismatch for the $Folder archive."
        }

        $expanded = Join-Path $staging 'expanded'
        Expand-Archive -LiteralPath $archive -DestinationPath $expanded
        $contents = @(Get-ChildItem -LiteralPath $expanded -Directory)
        if ($contents.Count -ne 1 -or -not (Test-Path -LiteralPath (Join-Path $contents[0].FullName $Executable) -PathType Leaf)) {
            throw "Unexpected directory structure in the $Folder archive."
        }
        [System.IO.Directory]::Move($contents[0].FullName, $destination)
        Write-Host "Installed $Folder."
    } finally {
        $resolvedStaging = (Resolve-Path -LiteralPath $staging).Path
        if ((Split-Path -Parent $resolvedStaging) -eq $toolDirectory) {
            Remove-Item -LiteralPath $resolvedStaging -Recurse -Force
        }
    }
}

$jdk = @{
    Folder = 'jdk25'
    Executable = 'bin\javac.exe'
    Uri = 'https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.5.1%2B2/OpenJDK25U-jdk_x64_windows_hotspot_25.0.5.1_2.zip'
    Algorithm = 'SHA256'
    Checksum = '849d380ab0a64d9098e7d3a2de28beb73841c3b255c8284f019ccd8748c5eb5b'
}
Install-PortableArchive @jdk

$maven = @{
    Folder = 'maven'
    Executable = 'bin\mvn.cmd'
    Uri = 'https://archive.apache.org/dist/maven/maven-3/3.9.9/binaries/apache-maven-3.9.9-bin.zip'
    Algorithm = 'SHA512'
    Checksum = '8beac8d11ef208f1e2a8df0682b9448a9a363d2ad13ca74af43705549e72e74c9378823bf689287801cbbfc2f6ea9596201d19ccacfdfb682ee8a2ff4c4418ba'
}
Install-PortableArchive @maven
