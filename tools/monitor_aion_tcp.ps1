param(
    [int]$WaitSeconds = 300,
    [string]$OutputPath = 'C:\Games\aion\AIONLOG\client-tcp.log'
)

$ErrorActionPreference = 'SilentlyContinue'
$deadline = (Get-Date).AddSeconds($WaitSeconds)
$clientSeen = $false
$lastClientSeen = $null
$logged = @{}

Add-Content -LiteralPath $OutputPath -Value "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss.fff')] TCP monitor armed; waiting for aion.bin"

while ((Get-Date) -lt $deadline) {
    $clients = Get-CimInstance Win32_Process -Filter "Name = 'aion.bin'"
    if ($clients) {
        $clientSeen = $true
        $lastClientSeen = Get-Date
        foreach ($client in $clients) {
            $connections = Get-NetTCPConnection -OwningProcess $client.ProcessId
            foreach ($connection in $connections) {
                if ($connection.RemotePort -eq 0) { continue }
                $key = '{0}:{1}>{2}:{3}:{4}' -f $client.ProcessId, $connection.LocalAddress,
                    $connection.LocalPort, $connection.RemoteAddress, $connection.RemotePort
                $stateKey = "$key`:$($connection.State)"
                if (-not $logged.ContainsKey($stateKey)) {
                    $logged[$stateKey] = $true
                    Add-Content -LiteralPath $OutputPath -Value (
                        "[{0}] pid={1} {2}:{3} -> {4}:{5} state={6}" -f
                        (Get-Date -Format 'yyyy-MM-dd HH:mm:ss.fff'), $client.ProcessId,
                        $connection.LocalAddress, $connection.LocalPort,
                        $connection.RemoteAddress, $connection.RemotePort, $connection.State
                    )
                }
            }
        }
    } elseif ($clientSeen -and ((Get-Date) - $lastClientSeen).TotalSeconds -gt 5) {
        break
    }
    Start-Sleep -Milliseconds 50
}

Add-Content -LiteralPath $OutputPath -Value "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss.fff')] TCP monitor finished"
