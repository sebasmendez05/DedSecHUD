$DedSecTheme = @{
    
    Header = "Cyan"

    Success = "Green"

    Warning = "Yellow"

    Error = "Red"

    Secondary = "DarkGray"

    Text = "White"

}


function Get-DedSecColor {

    param(
        [string]$Type
    )


    if ($DedSecTheme.ContainsKey($Type)) {

        return $DedSecTheme[$Type]

    }


    return $DedSecTheme["Text"]

}