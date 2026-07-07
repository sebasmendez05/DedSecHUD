# Load Core

. "$PSScriptRoot\Core\Theme.ps1"
. "$PSScriptRoot\Core\Layout.ps1"
. "$PSScriptRoot\Core\Renderer.ps1"

. "$PSScriptRoot\Widgets\System.ps1"
. "$PSScriptRoot\Widgets\Network.ps1"

function Start-DedSecHUD {

    Clear-Host

    Write-Host "> INITIALIZING DEDSEC HUD..." -ForegroundColor Green

    $HUD = New-HUD

    $system = Add-Section $HUD "SYSTEM"

$systemInfo = Get-SystemInfo

foreach ($item in $systemInfo.GetEnumerator()) {
    Add-Item $system $item.Key $item.Value
}


$network = Add-Section $HUD "NETWORK"

$networkInfo = Get-NetworkInfo

foreach ($item in $networkInfo.GetEnumerator()) {
    Add-Item $network $item.Key $item.Value
}

    Render-HUD $HUD

}


New-Alias dedsec Start-DedSecHUD -Force

Export-ModuleMember -Function Start-DedSecHUD, Get-SystemInfo, Get-NetworkInfo -Alias dedsec