$path = "\\FSCA1\Users"
dir $path -Directory | where {$_.GetFileSystemInfos().Count -eq 0}
