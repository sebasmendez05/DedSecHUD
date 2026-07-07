Write-Host "LOADER STARTED"


$root = Split-Path $PSScriptRoot -Parent


$folders = @(
    "Core",
    "Widgets"
)


foreach ($folder in $folders) {


    $path = Join-Path $root $folder


    Write-Host "CHECKING $path"


    if (Test-Path $path) {


        Get-ChildItem -Path $path -Filter *.ps1 |
        Sort-Object Name |
        ForEach-Object {


            if ($_.Name -ne "Loader.ps1") {


                Write-Host "LOADING $($_.FullName)"

                . $_.FullName


            }

        }

    }

}