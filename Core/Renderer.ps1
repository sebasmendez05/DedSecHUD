function Render-HUD {

    param(
        $HUD
    )

    Clear-Host

    $width = 45

    $line = "═" * $width

    Write-Host "╔$line╗" -ForegroundColor Cyan

    Write-Host "║          DEDSEC SYSTEM HUD           ║" -ForegroundColor Cyan

    Write-Host "╠$line╣" -ForegroundColor Cyan


    foreach ($section in $HUD.Sections) {

        Write-Host ""

        Write-Host "[$($section.Title)]" -ForegroundColor Yellow


        foreach ($item in $section.Items) {

            $text = "{0,-12} {1}" -f $item.Label, $item.Value

            Write-Host " $text"

        }

    }


    Write-Host ""

    Write-Host "╚$line╝" -ForegroundColor Cyan

}