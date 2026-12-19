# Read server names from the text file
$servers = Get-Content -Path "C:\Temp_local\Servers.txt"

# Loop through each server and retrieve DNS server information
foreach ($server in $servers) {
    Write-Host "DNS Servers for $server"
    
    # Use WMI to query network adapter configuration
    $networkConfig = Get-WmiObject Win32_NetworkAdapterConfiguration -ComputerName $server | Where-Object { $_.IPAddress -ne $null }
    
    # Extract and display DNS server addresses
    $dnsServers = $networkConfig.DNSServerSearchOrder
    foreach ($dnsServer in $dnsServers) {
        Write-Host "  $dnsServer"
    }

    Write-Host ""
}
