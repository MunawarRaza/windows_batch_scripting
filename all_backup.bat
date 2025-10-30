@ECHO OFF
set "src=D:\scripts\logs"
set "dest=D:\scripts\copied"
robocopy "%src%" "%dest%" *.log_20* /z
ECHO Copy completed!
powershell Compress-Archive "D:\scripts\copied" -DestinationPath ('D:\scripts\backup\' + (get-date -Format yyyyMMdd) + '.zip')
ECHO Compressed completed!
del D:\scripts\copied\* /Q
ECHO Deleted completed
PAUSE