[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls -bor [Net.SecurityProtocolType]::Tls11 -bor [Net.SecurityProtocolType]::Tls12
# Download the package
function download() {$ProgressPreference="SilentlyContinue"; Invoke-WebRequest -Uri https://aka.ms/AzureConnectedMachineAgent -OutFile AzureConnectedMachineAgent.msi}
download

# Install the package
$exitCode = (Start-Process -FilePath msiexec.exe -ArgumentList @("/i", "AzureConnectedMachineAgent.msi" ,"/l*v", "installationlog.txt", "/qn") -Wait -Passthru).ExitCode
if($exitCode -ne 0) {
    $message=(net helpmsg $exitCode)
    throw "Installation failed: $message See installationlog.txt for additional details."
}

# Run connect command
& "$env:ProgramW6432\AzureConnectedMachineAgent\azcmagent.exe" connect --resource-group "DefaultResourceGroup-WUS" --tenant-id "5cbb0bbe-cb86-4aa4-b56d-03bd9f4be371" --location "westus2" --subscription-id "0587866f-40b1-466d-a75b-a0152b75bf33" --cloud "AzureCloud" --correlation-id "09a52356-2dbb-4f6d-8a83-274a708ec000"

if($LastExitCode -eq 0){Write-Host -ForegroundColor yellow "To view your onboarded server(s), navigate to https://portal.azure.com/#blade/HubsExtension/BrowseResource/resourceType/Microsoft.HybridCompute%2Fmachines"}


#tip:
[Net.ServicePointManager]::SecurityProtocol = "tls12, tls11, tls"

# Tools

# azcmagent show
# azcmagent disconnect
# azcmagent connect --subscription-id "0587866f-40b1-466d-a75b-a0152b75bf33" --resource-group "DefaultResourceGroup-WUS" --location "westus2"