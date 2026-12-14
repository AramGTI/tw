@echo off
set SITE=https://trustwallet-lime.vercel.app
mkdir static\css 2>nul
mkdir static\js 2>nul

curl -s -o index.html "%SITE%/"
for %%r in (onboarding create-account account import-wallet secure-wallet passcode recovery-phrase portfolio) do (
  curl -s -o %%r.html "%SITE%/%%r"
)
curl -s -o 404.html "%SITE%/"
curl -s -o static\css\main.73487d92.css "%SITE%/static/css/main.73487d92.css"
curl -s -o static\js\main.e0bfcaf5.js "%SITE%/static/js/main.e0bfcaf5.js"
curl -s -o favicon.ico "%SITE%/favicon.ico"
curl -s -o logo192.png "%SITE%/logo192.png"
curl -s -o logo512.png "%SITE%/logo512.png"
echo Bitti.
pause