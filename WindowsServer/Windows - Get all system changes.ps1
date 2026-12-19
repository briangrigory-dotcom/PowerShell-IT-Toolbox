# Define the date to search for system changes
$searchDate = Get-Date "2024-06-26"

# Define the start and end times for the search
$startTime = $searchDate.Date
$endTime = $startTime.AddDays(1)

# Define a list of event IDs that typically indicate system changes
$eventIds = @(
    11707,  # Installation completed successfully
    11724,  # Uninstallation completed successfully
    1033,   # Installation started
    1034,   # Uninstallation started
    19,     # Windows Update installation
    20,     # Windows Update installation failure
    21,     # Windows Update removal
    22,     # Windows Update removal failure
    6005,   # Event log service started (system boot)
    6006,   # Event log service stopped (system shutdown)
    7045    # Service installation
)

# Define the filter hashtable
$filterHashtable = @{
    LogName   = @('Application', 'System')
    Id        = $eventIds
    StartTime = $startTime
    EndTime   = $endTime
}

# Gather the events from the Application and System logs
$events = Get-WinEvent -FilterHashtable $filterHashtable

# Sort the events by time created
$sortedEvents = $events | Sort-Object TimeCreated

# Define the output file path
$outputFile = "SystemChanges_$($searchDate.ToString('yyyyMMdd')).csv"

# Export the results to a CSV file
$sortedEvents | Select-Object TimeCreated, Id, LevelDisplayName, Message | Export-Csv -Path $outputFile -NoTypeInformation

# Display the path to the output file
Write-Output "System changes for $($searchDate.ToShortDateString()) have been logged to $outputFile"
