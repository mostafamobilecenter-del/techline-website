@echo off
cd /d "%~dp0"
echo Tech Line Website - deploying to https://techline-online.web.app
echo started %date% %time% > publish-log.txt
call npx -y firebase-tools deploy --only hosting --project techline-acc --non-interactive >> publish-log.txt 2>&1
echo finished %date% %time% >> publish-log.txt
type publish-log.txt
echo.
echo Open: https://techline-online.web.app
pause
