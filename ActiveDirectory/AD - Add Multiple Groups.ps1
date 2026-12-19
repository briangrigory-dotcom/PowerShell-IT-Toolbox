# Import the Active Directory module
Import-Module ActiveDirectory

# Define the base OU where the groups will be created
$OU = "OU=NCHMS_SECURITY_GROUPS,DC=headquarters,DC=newcenturyhealth,DC=com"

# Define the group names to create
$GroupNames = @(
    "DIR.FSCRMCA1.CAREPROFILESHARE2.AuthorizationRequest.read",
    "DIR.FSCRMCA1.CAREPROFILESHARE2.AuthorizationRequest.write",
    "DIR.FSCRMCA1.CAREPROFILESHARE2.Eletter.read",
    "DIR.FSCRMCA1.CAREPROFILESHARE2.Eletter.write",
    "DIR.FSCRMCA1.CAREPROFILESHARE2.ReferralRequest.read",
    "DIR.FSCRMCA1.CAREPROFILESHARE2.ReferralRequest.write",
    "DIR.FSCRMCA1.CAREPROFILESHARE2.ServiceRequest.read",
    "DIR.FSCRMCA1.CAREPROFILESHARE2.ServiceRequest.write",
    "DIR.FSCRMCA1.CAREPROFILESHARE2.Welltok.read",
    "DIR.FSCRMCA1.CAREPROFILESHARE2.Welltok.write"
)

# Loop through each group name and create the group
foreach ($GroupName in $GroupNames) {
    # Check if the group already exists
    if (-not (Get-ADGroup -Filter { Name -eq $GroupName } -SearchBase $OU -ErrorAction SilentlyContinue)) {
        # Create the group
        New-ADGroup -Name $GroupName -Path $OU -GroupScope Global -GroupCategory Security
        Write-Output "Group '$GroupName' created successfully."
    } else {
        Write-Output "Group '$GroupName' already exists."
    }
}

Write-Output "Group creation process completed."
