New-DistributionGroup -Name Oncology Authorization Team -DisplayName Oncology Authorization Team -Alias OncologyAuthorizationTeam -PrimarySmtpAddress OncologyAuthorizationTeam@newcenturyhealth.com -ManagedBy Jeff Lumbera

# Add members
Add-DistributionGroupMember -Identity "Oncology Authorization Team" -Member "Alexis Vasquez", "Anthony Bautista"