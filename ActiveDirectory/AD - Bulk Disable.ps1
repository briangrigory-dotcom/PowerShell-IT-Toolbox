$users=Get-Content C:\TEMP_LOCAL\Usernames.txt
ForEach ($user in $users)
{
Disable-ADAccount -Identity $user
write-host "user $($user) has been disabled"
}