Connect-AzureAD
Set-AzureADUser -ObjectId attachments@newcenturyhealth.com -PasswordPolicies DisablePasswordExpiration
Get-AzureADUser -ObjectId attachments@newcenturyhealth.com | FL