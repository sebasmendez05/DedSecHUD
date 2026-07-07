Write-Host "LAYOUT LOADED"


function New-HUD {

    return [PSCustomObject]@{
        Sections = @()
    }

}


function Add-Section {

    param(
        $HUD,
        [string]$Title
    )


    $section = [PSCustomObject]@{
        Title = $Title
        Items = @()
    }


    $HUD.Sections += $section

    return $section

}


function Add-Item {

    param(
        $Section,
        [string]$Label,
        [string]$Value
    )


    $Section.Items += [PSCustomObject]@{
        Label = $Label
        Value = $Value
    }

}