Get-ADGroupMember "Marketing and Finance" | Select Nameu
Get-ADGroupMember "EDI Business Users" | Select Name
Get-ADGroupMember "EDWCubeReader" | Select Name | Sort-Object -Property Name

Get-ADGroupMember "CustomerServiceRepresentative" | Select Name | Sort-Object -Property Name
Get-ADGroupMember "QAImports" | Select Name | Sort-Object -Property Name
Get-ADGroupMember "Finance" | Select Name | Sort-Object -Property Name
Get-ADGroupMember "Finance Read Only" | Select Name | Sort-Object -Property Name
Get-ADGroupMember "NCH Accounting" | Select Name | Sort-Object -Property Name

Get-ADGroupMember "BI Clinical Analytics" | Select Name | Sort-Object -Property Name
Get-ADGroupMember "UM Analytics" | Select Name | Sort-Object -Property Name

Get-ADGroupMember "Finance User Power" | Select Name | Sort-Object -Property Name

Get-ADGroupMember "FLR Staff" | Select Name | Sort-Object -Property Name


Get-ADGroupMember "NCH Remote Staff" | Select Name | Sort-Object -Property Name

Get-ADGroupMember "Jeff Dang University" | Select Name | Sort-Object -Property Name
Get-ADGroupMember "PuneIC" | Select Name | Sort-Object -Property Name
Get-ADGroupMember "CR Staff" | Select Name | Sort-Object -Property Name
Get-ADGroupMember "ImplementationAnalytics" | Select Name | Sort-Object -Property Name

Get-ADGroupMember "EDWBI" | Select Name | Sort-Object -Property Name
Get-ADGroupMember "UMSupervisors" | Select Name | Sort-Object -Property Name
Get-ADGroupMember "Payer Solutions Analytics" | Select Name | Sort-Object -Property Name
Get-ADGroupMember "BI Clinical Analytics" | Select Name | Sort-Object -Property Name

Get-ADGroupMember "UM Department" | Select Name | Sort-Object -Property Name

Get-ADGroupMember "AdminCareProRD" | Select Name | Sort-Object -Property Name
Get-ADGroupMember "FINANCE" | Select Name | Sort-Object -Property Name
Get-ADGroupMember "ImplementationAnalytics" | Select Name | Sort-Object -Property Name
Get-ADGroupMember "NetOPS" | Select Name | Sort-Object -Property Name
Get-ADGroupMember "CareXchange Read Only" | Select Name | Sort-Object -Property Name

# Daisy's Quarterly Rerport
Get-ADGroupMember "NCH Accounting" | Select Name | Sort-Object -Property Name
Get-ADGroupMember "Finance Read Only" | Select Name | Sort-Object -Property Name

Get-ADGroupMember "CR Staff" | Select Name | Sort-Object -Property Name
Get-ADGroupMember "FLR Staff" | Select Name | Sort-Object -Property Name

Get-ADGroupMember "Data Users EDI" | Select Name | Sort-Object -Property Name
Get-ADGroupMember "Intune Testing Deployment" | Select Name | Sort-Object -Property Name
Get-ADGroupMember "SSIS DEVS" | Select Name | Sort-Object -Property Name
Get-ADGroupMember "IT Infrastructure and Support" | Select Name | Sort-Object -Property Name
Get-ADGroupMember "Admin_CarePro_Prod" | Select Name | Sort-Object -Property Name
Get-ADGroupMember "Data Services Server Admins" | Select Name | Sort-Object -Property Name
Get-ADGroupMember "Domain Admins" | Select Name | Sort-Object -Property Name
Get-ADGroupMember "ServerAdmins" | Select Name | Sort-Object -Property Name
Get-ADGroupMember "AdminEnterprise" | Select Name | Sort-Object -Property Name
Get-ADGroupMember "ImedRx Admins" | Select Name | Sort-Object -Property Name
Get-ADGroupMember "Database Administrators" | Select Name | Sort-Object -Property Name

Invoke-Command -ComputerName ENTERPRISE -ScriptBlock{Get-LocalGroupMember -Name 'Administrators'} | Select Name | Sort-Object -Property Name
Invoke-Command -ComputerName SQLCORECA1 -ScriptBlock{Get-LocalGroupMember -Name 'Administrators'} | Select Name | Sort-Object -Property Name
Invoke-Command -ComputerName APPINT1 -ScriptBlock{Get-LocalGroupMember -Name 'Administrators'} | Select Name | Sort-Object -Property Name

Get-ADUser admin_ehughes -Properties *
Get-ADUser admin_ehughes -Properties whenChanged
Get-ADUser admin_thinhp -Properties whenChanged

Get-ADGroupMember -Identity "iis.uat.gemini.encounters.http" -Recursive |
    ForEach-Object {
        if ($_.objectClass -eq 'user') {
            $user = Get-ADUser $_ -Properties DistinguishedName
            # Extract OU path without CN= and DC=
            $ou = ($user.DistinguishedName -split ',CN=.*?,')[0] -replace '^CN=.*?,',''
            [PSCustomObject]@{
                Name  = $user.Name
                OU    = ($ou -replace 'DC=', '' -replace ',', '/' )
            }
        }
    } | Sort-Object Name | Format-Table -AutoSize

