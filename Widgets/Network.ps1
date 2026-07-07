function Get-NetworkInfo {


    $adapter = Get-NetAdapter |
        Where-Object {
            $_.Status -eq "Up"
        } |
        Select-Object -First 1



    $ip = Get-NetIPAddress |
        Where-Object {
            $_.AddressFamily -eq "IPv4" -and
            $_.InterfaceAlias -eq $adapter.Name
        } |
        Select-Object -First 1



    return @{

        STATUS = if ($adapter) {
            "CONNECTED"
        }
        else {
            "OFFLINE"
        }


        ADAPTER = if ($adapter) {
            $adapter.Name
        }
        else {
            "NONE"
        }


        IP = if ($ip) {
            $ip.IPAddress
        }
        else {
            "N/A"
        }

    }

}