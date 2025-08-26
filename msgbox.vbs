' msgbox.vbs – Non-blocking, always-on-top persistent window
Set objShell = CreateObject("WScript.Shell")

message = WScript.Arguments.Item(0)
title = "Backup Sync Error"

' Create temporary file for the message window
Set objFSO = CreateObject("Scripting.FileSystemObject")
tempVbs = objFSO.GetSpecialFolder(2) & "\persistent_popup.vbs"

Set objFile = objFSO.CreateTextFile(tempVbs, True)
objFile.WriteLine "msg = """ & message & """"
objFile.WriteLine "Set WshShell = CreateObject(""WScript.Shell"")"
objFile.WriteLine "Set objPopup = CreateObject(""WScript.Shell"")"
objFile.WriteLine "WshShell.AppActivate """" 'Activate dummy window"
objFile.WriteLine "MsgBox msg, 64, """ & title & """"
objFile.Close

' Launch the popup in new process, non-blocking
CreateObject("WScript.Shell").Run "wscript.exe """ & tempVbs & """", 1, False
