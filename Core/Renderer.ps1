function Render-HUD {

    param(
        $HUD
    )


    Clear-Host


    $width = 45

    $line = "═" * $width


    $headerColor = Get-DedSecColor Header
    $textColor = Get-DedSecColor Text
    $secondaryColor = Get-DedSecColor Secondary



    Write-Host ""

    Write-Host "╔$line╗" -ForegroundColor $headerColor

    Write-Host "║          DEDSEC SYSTEM HUD           ║" -ForegroundColor $headerColor

    Write-Host "╠$line╣" -ForegroundColor $headerColor



    foreach ($section in $HUD.Sections) {


        Write-Host ""

        Write-Host "[$($section.Title)]" -ForegroundColor $secondaryColor



        foreach ($item in $section.Items) {


            $text = "{0,-12} {1}" -f $item.Label, $item.Value


            Write-Host " $text" -ForegroundColor $textColor


        }


    }



    Write-Host ""

    Write-Host "╚$line╝" -ForegroundColor $headerColor

}