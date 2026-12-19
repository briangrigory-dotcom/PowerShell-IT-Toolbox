# PowerShell script you have provided is for retrieving the LAPS (Local Administrator Password Solution) password and expiration time for a specified computer
# Import the LAPS module
Import-Module AdmPwd.PS

# Retrieve the LAPS password and expiration time for the specified computer
$computerName = "FSFL1"
$passwordInfo = Get-AdmPwdPassword -ComputerName $computerName

# Check if the password information was retrieved successfully
if ($passwordInfo) {
    $passwordInfo | Format-List
} else {
    Write-Host "No LAPS information found for computer: $computerName"
}
