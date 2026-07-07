# Load Core

. "$PSScriptRoot\Core\Theme.ps1"
. "$PSScriptRoot\Core\Layout.ps1"
. "$PSScriptRoot\Core\Renderer.ps1"

. "$PSScriptRoot\Widgets\System.ps1"

function Start-DedSecHUD {

    Clear-Host

    Write-Host "> INITIALIZING DEDSEC HUD..." -ForegroundColor Green

    $HUD = New-HUD

    $system = Add-Section $HUD "SYSTEM"


$systemInfo = Get-SystemInfo


foreach ($item in $systemInfo.GetEnumerator()) {

    Add-Item $system $item.Key $item.Value

}

    Render-HUD $HUD

}


New-Alias dedsec Start-DedSecHUD -Force

Export-ModuleMember -Function Start-DedSecHUD, Get-SystemInfo -Alias dedsec