while ($true) {
    $userInput = Read-Host "Type a command or 'exit' to quit"

    if ($userInput -eq "exit") {
        break
    }
    elseif ($userInput -eq "mapsview") {
        Write-Host "SIMPANG KEMINGKING DALAM ATAU DESA KEMINGKING DALAM" -ForegroundColor Blue
    }
    elseif ($userInput -eq "buka_pengakses_kemingking_dalam") {
        Write-Host "https://vercel.app" -ForegroundColor Magenta
    }
    elseif ($userInput -eq "userlogin") {
        Write-Host "SILAHKAN MASUKKAN USERNAME ANDA JIKA BENAR JIKA ADA SAMA DI SITUS" -ForegroundColor Red
    }
    elseif ($userInput -eq "admin password admin123") {
        Write-Host "LOGIN USERNAME SUKSES" -ForegroundColor Red
    }
    elseif ($userInput -eq "buka_perkejaan_kemingking_dalam") {
        Write-Host "https://vercel.app atau irm 'https://githubusercontent.com' | iex" -ForegroundColor Green
    }
    elseif ($userInput -eq "informasi") {
        Write-Host "2026 UNDANG UNDANG" -ForegroundColor Red
    }
    elseif ($userInput -eq "_hubungi") {
        Write-Host "supportkemingkingdalam@gmail.com" -ForegroundColor Red
    }
    elseif ($userInput -eq "createNew_cards") {
        Write-Host "irm 'https://githubusercontent.com' | iex" -ForegroundColor Magenta
    }
    else {
        Write-Host "Unrecognized input" -ForegroundColor Gray
    }
}
