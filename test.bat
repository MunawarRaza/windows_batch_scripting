@ECHO OFF

powershell $date = (get-date.adddays(-90))
powershell Compress-Archive "D:\scripts\copied" -DestinationPath ('D:\scripts\backup\' + $date + '.zip')

pause
