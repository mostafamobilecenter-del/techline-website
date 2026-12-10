@echo off
cd /d "%~dp0"
echo Tech Line Website - deploying to https://techline-online.web.app
echo started %date% %time% > deploy-log.txt
where node >> deploy-log.txt 2>&1
echo using npx firebase-tools >> deploy-log.txt
echo [1/2] Creating site (first time only)...
call npx -y firebase-tools hosting:sites:create techline-online --project techline-acc >> deploy-log.txt 2>&1
echo [2/2] Uploading...
call npx -y firebase-tools deploy --only hosting --project techline-acc >> deploy-log.txt 2>&1
echo finished %date% %time% >> deploy-log.txt
type deploy-log.txt
echo.
echo Open: https://techline-online.web.app
pause
