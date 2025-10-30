echo on
NET USE \\EP-OL-853\IPC$ /u:server\administrator password
robocopy D:\scripts\backup\ \\EP-OL-853\Script\backups\ /XD * /Z

pause