do{
echo "Unit agnostic, but stay consistent."
[single]$F = Read-Host -Prompt "What is the current free space on the disk to be extended?"
[single]$T = Read-Host -Prompt "What is the current total size of the disk to be extended?"
[single]$D = Read-Host -Prompt "What is the percent free space you desire, in decimal form?"


#T=current disk total
#F=current free space
#D=desired free space percentage to achieve in decimal form
#X=Amount to increase disk by to achieve D


$X = [math]::abs((($D * $T) - $F)/(1 - $D))
echo "You need to add $X to the disk"

$A = Read-Host -Prompt  "Again? (y/n)"
}

while ($A -eq "y")

