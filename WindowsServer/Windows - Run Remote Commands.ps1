# The remote computer has to have WINRM QUICKCONFIG run before you can run commands
Enter-PSSession -ComputerName CA-J9LY0X2 -Credential admin_bgrigory
Add-LocalGroupMember -Group "Remote Desktop Users" -Member "RCOLE"

Enter-PSSession -ComputerName adsync-02 -Credential admin_bgrigory
