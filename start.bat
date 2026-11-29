@echo off
cd /d "%~dp0"
if not exist client\dist (
  echo First run: installing, please wait...
  call npm run setup
)
start "" http://localhost:4000
call npm start
pause
