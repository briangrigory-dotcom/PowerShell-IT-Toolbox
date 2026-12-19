Function Test-ADAuthentication {
    param(
        [string]$Username = "svc_FHIRCopy"
    )

    # Prompt for password securely
    $SecurePassword = Read-Host -AsSecureString "Enter password for $Username"

    # Convert SecureString to plain text (caution: only briefly!)
    $Ptr = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($SecurePassword)
    $PlainPassword = [System.Runtime.InteropServices.Marshal]::PtrToStringBSTR($Ptr)

    try {
        $entry = New-Object DirectoryServices.DirectoryEntry("", $Username, $PlainPassword)
        return ($entry.psbase.name -ne $null)
    } catch {
        return $false
    } finally {
        # Clean up memory
        [System.Runtime.InteropServices.Marshal]::ZeroFreeBSTR($Ptr)
    }
}

# Run it
Test-ADAuthentication
