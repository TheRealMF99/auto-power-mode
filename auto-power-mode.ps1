# Process names WITHOUT .exe
$games = @("MyGame", "AnotherGame")

$balanced  = "00000000-0000-0000-0000-000000000000"   # Balanced
$efficient = "961cc777-2547-4f9d-8174-7d86181b8a7a"   # Best power efficiency

$active = $false

function OnBattery {
    (Get-CimInstance Win32_Battery | Select-Object -First 1).BatteryStatus -eq 1
}

while ($true) {
    $running = [bool](Get-Process -Name $games -ErrorAction SilentlyContinue)

    if ($running -and -not $active -and (OnBattery)) {
        powercfg /overlaysetactive $balanced
        $active = $true
    }
    elseif (-not $running -and $active) {
        powercfg /overlaysetactive $efficient
        $active = $false
    }
    Start-Sleep -Seconds 5
}
