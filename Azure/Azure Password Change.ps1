Set-AdUser -Identity <username> -ChangePasswordAtLogon $True -PassThru | Set-AdUser -ChangePasswordAtLogon $False

$Password = ConvertTo-SecureString -String "woi@Siz8r!mz#p" -Force –AsPlainText
Get-AzureADUser -ObjectId "eojwang@newcenturyhealth.com" | Set-AzureADUserPassword -Password $Password
