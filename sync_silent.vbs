Set fso = CreateObject("Scripting.FileSystemObject")
Set WshShell = CreateObject("WScript.Shell")

' Get the folder where this VBS file is located
scriptDir = fso.GetParentFolderName(WScript.ScriptFullName)

' Build full path to sync.bat in the same folder
batFile = fso.BuildPath(scriptDir, "sync.bat")

' Run the batch file hidden (0), without waiting (False)
WshShell.Run """" & batFile & """", 0, False
