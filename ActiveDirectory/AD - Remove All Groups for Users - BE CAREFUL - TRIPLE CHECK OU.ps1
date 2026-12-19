#PICKING THE WRONG OU WILL HAVE BAD EFFECTS!!!
#Choose Organizational Unit
$SearchBase = "OU=NCHMS_Disabled_Users,DC=Headquarters,DC=NewCenturyHealth,DC=com"
$Users = Get-ADUser -filter * -SearchBase $SearchBase -Properties MemberOf
ForEach($User in $Users){
    $User.MemberOf | Remove-ADGroupMember -Member $User -Confirm:$false
}
