# Prompt the user for input
$userInput = Read-Host "NAMA:"

# Output a responsive reply using the same text
Write-Host "? $userInput"

# Prompt the user for input
$userInput = Read-Host "ALAMAT:"

# Output a responsive reply using the same text
Write-Host "? $userInput"

}
    elseif ($userInput -eq "backToprevious") {
        Write-Host "irm https://raw.githubusercontent.com/kasangjambijayaibnuputra-tech/Perkejaan-Kemingking-Dalam/refs/heads/main/Kemingking%20Dalam.ps1 | iex" -ForegroundColor Red