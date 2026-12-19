Get-Service -Name snmp*
Enable-WindowsOptionalFeature -online -FeatureName SNMP
DISM /online /add-capability /capabilityname:SNMP.Client~~~~0.0.1.0
Get-WindowsCapability -Online -Name "SNMP*"

winrm quickconfig