# Ensure the Active Directory module is available
Import-Module ActiveDirectory

# Get all domain controllers in the domain
$domainControllers = Get-ADDomainController -Filter *

# Initialize an array to store the results
$dcInfoList = @()

# Loop through each domain controller and gather information
foreach ($dc in $domainControllers) {
    # Store FQDN and Site of the DC
    $FQDN = $dc.HostName
    $Site = $dc.Site

    # Initialize variables
    $IP = "Unknown"
    $OS = "Unknown"

    # Try to get the IP address using Test-Connection, with error handling
    try {
        $IP = (Test-Connection -ComputerName $FQDN -Count 1 -ErrorAction Stop).IPv4Address.IPAddressToString
    } catch {
        Write-Warning "Failed to ping $FQDN. Attempting DNS resolution..."
        
        # Try DNS resolution as a fallback
        try {
            $IP = (Resolve-DnsName -Name $FQDN -ErrorAction Stop | Where-Object { $_.QueryType -eq 'A' }).IPAddress
        } catch {
            Write-Warning "DNS resolution failed for $FQDN. Setting IP as Unknown."
        }
    }

    # Try to get the operating system details, with error handling
    try {
        $OS = (Get-WmiObject -Class Win32_OperatingSystem -ComputerName $FQDN -ErrorAction Stop).Caption
    } catch {
        Write-Warning "Failed to retrieve OS details for $FQDN. Setting OS as Unknown."
    }

    # Create a custom object to hold the information
    $dcInfo = [PSCustomObject]@{
        FQDN    = $FQDN
        IP      = $IP
        OS      = $OS
        Site    = $Site
    }

    # Add the custom object to the result array
    $dcInfoList += $dcInfo
}

# Output the list
$dcInfoList | Format-Table -AutoSize
