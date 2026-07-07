. "$PSScriptRoot\Core\Layout.ps1"


function Start-DedSecHUD {

    Write-Host "INITIALIZING DEDSEC HUD..." -ForegroundColor Green

    $HUD = New-HUD

    Write-Host "HUD ENGINE ONLINE" -ForegroundColor Cyan

}


Set-Alias dedsec Start-DedSecHUD


Export-ModuleMember -Function Start-DedSecHUD -Alias dedsec