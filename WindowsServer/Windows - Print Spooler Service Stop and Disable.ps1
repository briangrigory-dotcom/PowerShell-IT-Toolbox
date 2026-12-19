$computers = Get-Content -Path "c:\temp\serverList.txt"

foreach ($computer in $computers) {
    if(!(Test-Connection -ComputerName $computer -Count 1 -Quiet)){
        Write-Output "$computer is offline"
        continue
    }

    $service = Get-Service -Name Spooler -ComputerName $computer

    if ($service.Status -eq 'Running') {
        Write-Output "$($service.DisplayName) is $($service.Status) on $computer and needs to be disabled"
        $service | Stop-Service -Force
        $service | Set-Service -StartupType Disabled
    }
    else {
        Write-Output "Status of $($service.DisplayName) is $($service.Status) on $computer"
    }
}
