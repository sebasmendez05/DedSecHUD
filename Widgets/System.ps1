function Get-SystemInfo {

    return @{

        STATUS = "ONLINE"

        USER = $env:USERNAME

        HOST = $env:COMPUTERNAME

        OS = (Get-CimInstance Win32_OperatingSystem).Caption

        ARCH = $env:PROCESSOR_ARCHITECTURE

        POWERSHELL = $PSVersionTable.PSVersion.ToString()

    }

}