@ECHO OFF
set "src=D:\scripts\logs"
set "dest=D:\scripts\copied"
robocopy "%src%" "%dest%" *.log_20* /z
ECHO Copy completed!
powershell Compress-Archive "D:\scripts\copied" -DestinationPath ('D:\scripts\backup\' + (get-date -Format yyyy-MM-dd) + '.zip')
ECHO Compressed completed!
NET USE \\EP-OL-853\IPC$ /u:server\administrator password 
robocopy D:\scripts\backup\ \\EP-OL-853\Script\backups\ /XD * /Z
ECHO Transfered to remote Server
del D:\scripts\copied\* /Q
ECHO Deletion completed
PAUSE