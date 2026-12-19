# Get the Windows Security Intelligence Version
$DefenderKey = "HKLM:\SOFTWARE\Microsoft\Windows Defender\Signature Updates"
$SigVersion = Get-ItemProperty -Path $DefenderKey -Name "AVSignatureVersion"

if ($SigVersion -ne $null) {
    Write-Output "Windows Security Intelligence Version: $($SigVersion.AVSignatureVersion)"
} else {
    Write-Output "Unable to retrieve Windows Security Intelligence Version."
}
