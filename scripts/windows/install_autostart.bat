@echo off
chcp 65001 >nul
rem ARS 스튜디오 서버를 "로그인 시 자동 시작"으로 등록하고, 지금 바로 한 번 시작한다.

schtasks /Create /F /TN "ARS Studio Server" /SC ONLOGON /TR "wscript.exe \"%~dp0run_server_hidden.vbs\""
if errorlevel 1 (
  echo.
  echo [실패] 자동 시작 등록에 실패했습니다. 이 파일을 마우스 오른쪽 클릭 - "관리자 권한으로 실행"으로 다시 시도해 보세요.
  pause
  exit /b 1
)

echo.
echo [완료] 이제 PC에 로그인하면 ARS 스튜디오 서버가 자동으로 시작됩니다.
echo        로그: ars\data\server.log  /  접속: http://localhost:8000
echo.
echo 지금 바로 서버를 시작합니다...
wscript.exe "%~dp0run_server_hidden.vbs"
echo 시작되었습니다. 10초 후 브라우저에서 http://localhost:8000 을 열어 확인하세요.
pause
