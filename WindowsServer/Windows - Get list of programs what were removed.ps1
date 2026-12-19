# Gets a list of programs what were removed

Get-WinEvent -LogName Application | Where-Object { $_.Id -eq 11724 -or $_.Id -eq 1034 } | Format-Table -AutoSize TimeCreated, Id, LevelDisplayName, Message
