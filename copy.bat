
$IPCHost = "EP-OL-853"              			# Host name to create IPC$ share with
$IPCUser = "administrator"            # Authentication 
$IPCPwd  = "password"               			#for IPC$ share
NET USE \\$IPCHost\IPC$ /u:$IPCUser $IPCPwd
robocopy D:\scripts\backup\ \\EP-OL-853\Script\backups\ 
