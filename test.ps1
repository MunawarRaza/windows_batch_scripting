$contents = Get-ChildItem -Path "D:\scripts\copied" -Force -Recurse -File | Select-Object -First 1
echo $contents