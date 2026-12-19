# Define the remote server name
$remoteServer = "lss.headquarters.newcenturyhealth.com"

# Define the credentials if needed
# $credential = Get-Credential

# Script block to run on the remote server
$scriptBlock = {
    Import-Module WebAdministration
    $bindings = Get-WebBinding
    $httpEnabled = $bindings | Where-Object { $_.bindingInformation -like "*:80:*" }
    $httpsEnabled = $bindings | Where-Object { $_.bindingInformation -like "*:443:*" }

    [PSCustomObject]@{
        HTTPEnabled  = if ($httpEnabled) { $true } else { $false }
        HTTPSEnabled = if ($httpsEnabled) { $true } else { $false }
    }
}

# Invoke the script block on the remote server
$result = Invoke-Command -ComputerName $remoteServer -Credential $credential -ScriptBlock $scriptBlock

# Output the result
Write-Output "HTTP Enabled: $($result.HTTPEnabled)"
Write-Output "HTTPS Enabled: $($result.HTTPSEnabled)"
