# Load Core

. "$PSScriptRoot\Core\Loader.ps1"

function Start-DedSecHUD {

    Clear-Host

    Write-Host "> INITIALIZING DEDSEC HUD..." -ForegroundColor Green

    $HUD = New-HUD

    $system = Add-Section $HUD "SYSTEM"

$systemInfo = Get-SystemInfo

foreach ($item in $systemInfo.GetEnumerator()) {
    Add-Item $system $item.Key $item.Value
}

$dev = Add-Section $HUD "DEVELOPMENT"

$devInfo = Get-DevToolsInfo

foreach ($item in $devInfo.GetEnumerator()) {

    Add-Item $dev $item.Key $item.Value

}

$git = Add-Section $HUD "GIT"

$gitInfo = Get-GitInfo

foreach ($item in $gitInfo.GetEnumerator()) {

    Add-Item $git $item.Key $item.Value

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

