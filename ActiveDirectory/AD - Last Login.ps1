Get-ADUser jdang -Properties WhenChanged

get-aduser jdang | get-adreplicationattributemetadata -server dcca -properties useraccountcontrol | select lastoriginatingchangetime