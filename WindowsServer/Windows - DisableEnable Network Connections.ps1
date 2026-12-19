# wmic nic get name,index

# 1 Marvell AVASTAR Wireless-AC Network Controller  
wmic path win32_networkadapter where index=1 call disable
wmic path win32_networkadapter where index=1 call enable

# 14 Dell GigabitEthernet 
wmic path win32_networkadapter where index=14 call disable
wmic path win32_networkadapter where index=14 call enable

# Using Powershell
Get-NetAdapter | Format-Table Name, InterfaceDescription -Auto
Disable-NetAdapter -Name 'Wi-Fi'
Enable-NetAdapter -Name 'Wi-fi'
