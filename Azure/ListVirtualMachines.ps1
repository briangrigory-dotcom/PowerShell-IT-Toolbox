
# Get Azure Virtual Machine Inventory
# Author: Griggs
# Purpose: List Azure VMs and their current status

# Connect to Azure
Connect-AzAccount

# Get all Azure Virtual Machines
$VMs = Get-AzVM -Status

# Display VM information
$VMs | Select-Object `
    Name,
    ResourceGroupName,
    Location,
    HardwareProfile,
    @{Name="PowerState";Expression={
        ($_.Statuses | Where-Object Code -like "PowerState/*").DisplayStatus
    }} |
    Format-Table -AutoSize
