# Load Core

. "$PSScriptRoot\Core\Layout.ps1"
. "$PSScriptRoot\Core\Renderer.ps1"

function Start-DedSecHUD {

    Clear-Host

    Write-Host "> INITIALIZING DEDSEC HUD..." -ForegroundColor Green

    $HUD = New-HUD

    $system = Add-Section $HUD "SYSTEM"

    Add-Item $system "STATUS" "ONLINE"
    Add-Item $system "USER" $env:USERNAME
    Add-Item $system "HOST" $env:COMPUTERNAME

    Render-HUD $HUD

}


New-Alias dedsec Start-DedSecHUD -Force

Export-ModuleMember -Function Start-DedSecHUD -Alias dedsec