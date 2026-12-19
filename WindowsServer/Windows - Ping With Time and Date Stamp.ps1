ping.exe -t 192.168.107.104 |Foreach{"{0} - {1}" -f (Get-Date),$_} > C:\temp\pingtest.txt
ping.exe -t 192.168.107.104 |Foreach{"{0} - {1}" -f (Get-Date),$_}

