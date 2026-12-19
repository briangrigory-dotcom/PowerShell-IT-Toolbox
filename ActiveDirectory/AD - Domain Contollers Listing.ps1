# Import the Active Directory module
Import-Module ActiveDirectory

# Get all domain controllers in the current domain
$domainControllers = Get-ADDomainController -Filter *

# Loop through each domain controller and retrieve its name and IP address
foreach ($dc in $domainControllers) {
    $computerName = $dc.Name
    Write-Output "Domain Controller: $computerName"
    
    try {
        # Try to get IP address using AD computer object (if available)
        $adComputer = Get-ADComputer -Identity $computerName -Properties IPv4Address
        if ($adComputer.IPv4Address) {
            Write-Output "IP Address: $($adComputer.IPv4Address)"
            continue
        }
    }
    catch {
        # If AD property fails, try DNS resolution
        try {
            $ipAddress = (Resolve-DnsName -Name $computerName -ErrorAction Stop).IPAddress
            if ($ipAddress) {
                Write-Output "IP Address: $ipAddress"
                continue
            }
        }
        catch {
            # Final fallback: try Test-Connection (ping) with error handling
            try {
                $ipAddress = (Test-Connection -ComputerName $computerName -Count 1 -ErrorAction Stop).IPv4Address.IPAddressToString
                Write-Output "IP Address: $ipAddress"
            }
            catch {
                Write-Output "IP Address: Could not resolve"
            }
        }
    }
}