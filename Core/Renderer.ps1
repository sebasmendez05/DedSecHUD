function Render-HUD {

    param($HUD)

    Clear-Host

    Write-Host ""

    Write-Host "╔══════════════════════════════════════╗" -ForegroundColor Cyan

    foreach ($section in $HUD.Sections) {

        Write-Host ("║ {0}" -f $section.Title) -ForegroundColor Green

        foreach ($item in $section.Items) {

            Write-Host ("║  {0,-10} : {1}" -f $item.Label,$item.Value)

        }

        Write-Host "╠══════════════════════════════════════╣" -ForegroundColor DarkCyan

    }

    Write-Host "╚══════════════════════════════════════╝" -ForegroundColor Cyan

}