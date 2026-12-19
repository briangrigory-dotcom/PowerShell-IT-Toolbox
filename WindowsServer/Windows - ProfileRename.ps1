$name = Read-Host 'What is the user name?'
$oldname = Read-Host 'What would you like the is the user name?'

Rename-Item -Path C:\Users\$name -NewName C:\Users\$user_old
New-Item -ItemType directory -Path C:\Users\$name
Copy-Item C:\Users\$oldname C:\Users\$user -Verbose
Copy-Item C:\Users\$oldname\Desktop C:\Users\$name -Recurse -Verbose
Copy-Item C:\Users\$oldname\Documents C:\Users\$name -Recurse -Verbose
Copy-Item C:\Users\$oldname\Downloads C:\Users\$name -Recurse -Verbose
Copy-Item C:\Users\$oldname\Favorites C:\Users\$name -Recurse -Verbose
#Copy-Item C:\Users\$oldname\Music C:\Users\$name -Recurse -Verbose
Copy-Item C:\Users\$oldname\Pictures C:\Users\$name -Recurse -Verbose
Copy-Item C:\Users\$oldname\Videos C:\Users\$name -Recurse -Verbose
Copy-Item C:\Users\$oldname\AppData\Local\Google\Chrome\"User Data"\Default\Bookmarks C:\Users\$name -Recurse -Verbose