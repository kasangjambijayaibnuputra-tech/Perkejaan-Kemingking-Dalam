# Initialize variables
$balance = 0

# Function to generate a random alphanumeric captcha (6 characters)
function Get-RandomCaptcha {
    $chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789".ToCharArray()
    return -join ($chars | Get-Random -Count 6)
}

# Function to generate a random value in the thousands (1,000 to 9,000)
function Get-RandomThousands {
    return (Get-Random -Minimum 1 -Maximum 10) * 1000
}

# Function to run the captcha and collect the reward
function Invoke-CaptchaClaim {
    param ([int]$CurrentBalance)

    while ($true) {
        $captcha = Get-RandomCaptcha
        Write-Host "`n===============================" -ForegroundColor Cyan
        Write-Host "CAPTCHA CODE: $captcha" -ForegroundColor Yellow
        Write-Host "===============================" -ForegroundColor Cyan
        
        $userInput = Read-Host "Enter the captcha above to claim your reward"

        if ($userInput -ceq $captcha) {
            $reward = Get-RandomThousands
            Write-Host "Captcha verified! You unlocked a random claim of: $reward" -ForegroundColor Green

            # Require a 13-digit numeric input to apply the reward
            while ($true) {
                $accountInput = Read-Host "Enter a 13-digit number to add $reward to your balance"
                if ($accountInput -match '^\d{13}$') {
                    $CurrentBalance += $reward
                    Write-Host "Success! $reward added to ID [$accountInput]." -ForegroundColor Green
                    Write-Host "New Balance: $CurrentBalance" -ForegroundColor Cyan
                    return $CurrentBalance
                } else {
                    Write-Host "Invalid input. You must enter exactly 13 digits (numbers only)." -ForegroundColor Red
                }
            }
        } else {
            Write-Host "KESALAHAN: CAPTCHA SALAH COBA LAGI (case-sensitive). Generating a new one..." -ForegroundColor Red
        }
    }
}

# Run the initial captcha claim upon starting the script
Clear-Host
Write-Host "Selamat Datang! di Perkejaan Kemingking Dalam" -ForegroundColor Cyan
$balance = Invoke-CaptchaClaim -CurrentBalance $balance

# Main command loop
while ($true) {
    Write-Host "`n------------------------------------------------"
    Write-Host "Current Balance: $balance" -ForegroundColor Cyan
    Write-Host "Commands: 'add' (new captcha) | 'reset' (clear balance) | 'exit' (quit)"
    $command = (Read-Host "Enter command").Trim().ToLower()

    switch ($command) {
        "add" {
            $balance = Invoke-CaptchaClaim -CurrentBalance $balance
        }
        "reset" {
            $balance = 0
            Write-Host "SILAHKAN MASUKKAN PROMPT ATAU INPUT TEKS JIKA SAMA VALUE DI WHATSAPP CONTOH: .TARIK-UANG:LISTEN:123456789012345_BANK:BRI_VALUE:250000 ATAU MELALUI SMS TARIKUANG:///LISTEN:123456789012345_BANK:BRI/VALUE:_250000" -ForegroundColor Yellow
            Write-Host "Balance remaining reset to: $balance" -ForegroundColor Green
        }
        "exit" {
            Write-Host "hello world" -ForegroundColor Magenta
            exit
        }
        default {
            Write-Host "Unknown command. Please type 'add', 'reset', or 'exit'." -ForegroundColor Red
        }
    }
}
