' ARS 스튜디오 서버를 창 없이 백그라운드로 실행한다.
' 로그는 <저장소>/data/server.log 에 쌓인다.
Dim fso, shell, scriptDir, repoRoot, logPath, cmd
Set fso = CreateObject("Scripting.FileSystemObject")
Set shell = CreateObject("WScript.Shell")

scriptDir = fso.GetParentFolderName(WScript.ScriptFullName)          ' ...\ars\scripts\windows
repoRoot = fso.GetParentFolderName(fso.GetParentFolderName(scriptDir)) ' ...\ars

shell.CurrentDirectory = repoRoot
If Not fso.FolderExists(repoRoot & "\data") Then fso.CreateFolder(repoRoot & "\data")
logPath = repoRoot & "\data\server.log"

cmd = "cmd /c py -m ars_voice.web.server --port 8000 >> """ & logPath & """ 2>&1"
shell.Run cmd, 0, False
