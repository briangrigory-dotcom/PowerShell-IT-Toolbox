# Define the URL of your HTTPS site
$url = "https://dmobidataca2/reports"

# Send a web request to the URL and store the response
$response = Invoke-WebRequest -Uri $url -Method Head

# Check if the Strict-Transport-Security header is present
if ($response.Headers["Strict-Transport-Security"]) {
    Write-Host "HSTS Header is present:" $response.Headers["Strict-Transport-Security"]
} else {
    Write-Host "HSTS Header is NOT present."
}
