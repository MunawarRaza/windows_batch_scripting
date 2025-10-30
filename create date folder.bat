echo on
powershell New-Item -ItemType Directory -Path "D:\scripts\$((Get-Date).ToString('yyyy-MM-dd'))"
PAUSE