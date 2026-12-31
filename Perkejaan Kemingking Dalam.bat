@echo off
setlocal enabledelayedexpansion
title Selamat Datang di Terminal Perkejaan Kemingking Dalam

:: Initialize starting balance
set /a balance=0

:MAIN_MENU
cls
echo ====================================================
echo          SELAMAT DATANG DI TERMINAL PERKEJAAN KEMINGKING DALAM
echo ====================================================
echo Current Balance: %balance%
echo.
echo Available Commands:
echo   [add]   - Solve a Captcha to earn a random reward
echo   [reset] - Display "DITINJAU SEGERA" and reset balance to 0
echo   [exit]  - Display responsive "© 2027 Terminal Perkejaan Kemingking Dalam" and quit
echo ====================================================
set "cmd="
set /p "cmd=Enter command (add / reset / exit): "

if /i "%cmd%"=="add" goto GENERATE_CAPTCHA
if /i "%cmd%"=="reset" goto RESET_BALANCE
if /i "%cmd%"=="exit" goto EXIT_PROGRAM

echo.
echo [!] Invalid command. Please type add, reset, or exit.
timeout /t 2 >nul
goto MAIN_MENU

:GENERATE_CAPTCHA
:: Character pool for random letters and numbers
set "chars=ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"
set "captcha="

:: Generate a 6-character random alphanumeric captcha
for /l %%i in (1,1,6) do (
    set /a "rand=!random! %% 62"
    for %%r in (!rand!) do set "captcha=!captcha!!chars:~%%r,1!"
)

:VERIFY_CAPTCHA
cls
echo ====================================================
echo                 CAPTCHA VERIFICATION
echo ====================================================
echo Current Balance: %balance%
echo.
echo Captcha Code (Case-Sensitive):   [ %captcha% ]
echo.
set "user_cap="
set /p "user_cap=Enter the captcha above (or type 'back' to cancel): "

if /i "%user_cap%"=="back" goto MAIN_MENU

:: Exact match check
if "%user_cap%"=="%captcha%" (
    goto GENERATE_REWARD
) else (
    echo.
    echo [X] Incorrect captcha! Please try again.
    timeout /t 2 >nul
    goto VERIFY_CAPTCHA
)

:GENERATE_REWARD
:: Generate a random thousands value between 1,000 and 99,000
set /a "rand_thousand=(!random! %% 99 + 1) * 1000"

:GET_13_DIGIT
cls
echo ====================================================
echo                   CLAIM YOUR REWARD
echo ====================================================
echo [OK] Captcha Verified!
echo Reward Won: +%rand_thousand%
echo.
set "account_id="
set /p "account_id=Enter your 13-digit account number to claim: "

:: Validate that input is exactly 13 characters long
set "check_len=%account_id%"
if "%check_len%"=="" goto INVALID_13
if not "%check_len:~12,1%"=="" (
    if "%check_len:~13,1%"=="" goto CHECK_NUMERIC
)

:INVALID_13
echo.
echo [X] Error: Input must be exactly 13 digits long.
timeout /t 2 >nul
goto GET_13_DIGIT

:CHECK_NUMERIC
:: Ensure all 13 characters are numbers (0-9)
echo %account_id%| findstr /r "^[0-9][0-9]*$" >nul
if errorlevel 1 (
    echo.
    echo [X] Error: Only numbers (0-9) are allowed.
    timeout /t 2 >nul
    goto GET_13_DIGIT
)

:: Add the random thousands reward to the balance
set /a "balance+=rand_thousand"

echo.
echo [SUCCESS] %rand_thousand% has been added to ID %account_id%!
echo New Balance: %balance%
echo.
pause
goto MAIN_MENU

:RESET_BALANCE
cls
set /a balance=0
echo ====================================================
echo SILAHKAN MASUKKAN PROMPT ATAU INPUT TEKS JIKA SAMA VALUE DI WHATSAPP CONTOH: .TARIK-UANG:LISTEN:123456789012345_BANK:BRI_VALUE:250000 ATAU MELALUI SMS TARIKUANG:///LISTEN:123456789012345_BANK:BRI/VALUE:_250000
echo ====================================================
echo NOTIFIKASI PEMBERITAHUAN HATI-HATI JIKA MENGATASNAMAKAN TARIK UANG SEDANG DI TINJAU SEGERA: %balance%
echo.
pause
goto MAIN_MENU

:EXIT_PROGRAM
cls
echo ====================================================
:: Responsive greeting check based on current balance
if %balance% GTR 0 (
    echo hello world - Thank you for playing! Final Balance: %balance%
) else (
    echo hello world - Session ended with 0 balance. Goodbye!
)
echo ====================================================
echo.
pause
exit
