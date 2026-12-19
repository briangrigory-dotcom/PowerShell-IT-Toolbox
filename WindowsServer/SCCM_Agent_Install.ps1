$directoryPath = "C:\SCCMClient"

# Check if the directory exists
if (-Not (Test-Path -Path $directoryPath -PathType Container)) {
    # Directory does not exist, so run your PowerShell script here
    Write-Host "Directory does not exist. Running the script..."
    # Replace the following line with the actual command to run your script
    New-Item -ItemType directory -Path C:\SCCMClient
    Copy-Item -Path \\sccm\Client\ccmsetup.exe -Destination C:\SCCMClient
    Set-Location C:\SCCMClient
    .\ccmsetup.exe /mp:sccm.headquarters.newcenturyhealth.com /logon CCMDEBUGLOGGING=1 CCMLOGLEVEL=0 SMSSITECODE=NCH SITEREASSIGN=TRUE CCMLOGMAXSIZE=100000000
} else {
    Write-Host "Directory already exists."
}

