# Import AD Module
Import-Module ActiveDirectory

# Import the data from CSV file and assign it to a variable
$Import_csv = Import-Csv -Path "C:\temp\move.csv"

# Specify target OU where the users will be moved to
$TargetOU = "OU=No_Entra_Sync,OU=NCHMS_USERS,DC=headquarters,DC=newcenturyhealth,DC=com"

# Loop through each user in the CSV file
$Import_csv | ForEach-Object {
    # Retrieve and trim SamAccountName, and validate it's not null or empty
    $SamAccountName = $_.SamAccountName

    if (-not [string]::IsNullOrWhiteSpace($SamAccountName)) {
        $SamAccountName = $SamAccountName.Trim()
        Write-Host "Processing user: $SamAccountName"

        try {
            # Retrieve DN of User
            $User = Get-ADUser -Identity $SamAccountName -ErrorAction Stop

            if ($User -and $User.DistinguishedName) {
                Write-Host "Found DN for user: $($User.DistinguishedName)"

                # Move user to target OU
                Move-ADObject -Identity $User.DistinguishedName -TargetPath $TargetOU -ErrorAction Stop

                Write-Host "Successfully moved: $SamAccountName"
            } else {
                Write-Host "User not found or DN could not be determined: $SamAccountName"
            }
        } catch {
            Write-Host "Error moving user: $SamAccountName. $_"
        }
    } else {
        Write-Host "Invalid or empty SamAccountName in the file."
    }
}

Write-Host "Completed move."
