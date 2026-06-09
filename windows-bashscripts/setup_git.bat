@echo off
set "KEY_PATH=%USERPROFILE%\.ssh\id_github_fats"
set "CONFIG_PATH=%USERPROFILE%\.ssh\config"

echo === Starting Git SSH Setup ===

:: Generate SSH key if missing
if not exist "%KEY_PATH%" (
    echo Generating brand-new Ed25519 SSH key...
    ssh-keygen -t ed25519 -C "okpararonald0@gmail.com" -f "%KEY_PATH%" -N ""
) else (
    echo SSH key already exists.
)

:: Create SSH config
echo Configuring SSH routing...
(
echo Host github.com
echo   HostName github.com
echo   User git
echo   IdentityFile ~/.ssh/id_github_fats
echo   IdentitiesOnly yes
) > "%CONFIG_PATH%"

echo =================================================================
echo  COPY THE SSH KEY BELOW AND PASTE IT TO GITHUB:
echo  (Go to https://github.com -^> New SSH Key)
echo =================================================================
type "%KEY_PATH%.pub"
echo =================================================================
echo.

pause

:: Configure local git repo
echo Configuring local repository remote...
git remote set-url origin git@github.com:fats-cmd/skills.git
git branch -M main

:: Push files
echo Pushing code to GitHub...
git push -u origin main

echo === Setup Completed! ===
pause
