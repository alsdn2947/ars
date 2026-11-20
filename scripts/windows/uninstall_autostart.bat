@echo off
chcp 65001 >nul
rem ARS 스튜디오 서버 자동 시작 등록을 해제한다. (서버 자체를 끄지는 않음)

schtasks /Delete /F /TN "ARS Studio Server"
if errorlevel 1 (
  echo [안내] 등록된 자동 시작 작업이 없거나 이미 해제되었습니다.
) else (
  echo [완료] 자동 시작이 해제되었습니다.
)
echo 실행 중인 서버를 끄려면: 작업 관리자에서 py.exe(또는 python.exe) 프로세스를 종료하세요.
pause
