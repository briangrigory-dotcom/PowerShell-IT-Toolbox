#Production
#schtasks /create /tn "Patch Sunday Reboot" /tr "shutdown /r /t 90" /sc monthly /mo third /d sun /st 06:00 /ru "System" /rl HIGHEST
schtasks /delete /TN "Patch Sunday Reboot" /F
schtasks /create /TN "Patch Saturday Reboot" /tr "shutdown /r /t 90" /sc monthly /mo third /d sat /st 20:00 /ru "System" /rl HIGHEST /F


#Non Production
schtasks /delete /TN "Patch Sunday Reboot" /F
schtasks /create /tn "Patch Sunday Reboot" /tr "shutdown /r /t 90" /sc monthly /mo first /d sun /st 06:00 /ru "System" /rl HIGHEST

#SQLCORECA2
schtasks /create /tn "Patch Saturday Reboot" /tr "shutdown /r /t 90" /sc monthly /mo third /d sat /st 20:30 /ru "System" /rl HIGHEST

#DIPOLMAT
schtasks /create /tn "Patch Saturday Reboot" /tr "shutdown /r /t 90" /sc monthly /mo third /d sat /st 20:30 /ru "System" /rl HIGHEST


Enter-PSSession QAAPPINTCA1
schtasks /delete /TN "Patch Saturday Reboot" /F
Exit-PSSession



For /F %f in (c:\temp\testservers.txt) do schtasks /delete /tn "testTask" /s %f

