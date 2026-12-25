#!/data/data/com.termux/files/usr/bin/bash

# Initialize default balance
balance=0

# Function to generate a 4-character random alphanumeric captcha
generate_captcha() {
    chars="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"
    captcha=""
    for i in {1..4}; do
        rand_index=$((RANDOM % ${#chars}))
        captcha="${captcha}${chars:$rand_index:1}"
    done
}

# Clear screen cleanly
clear

while true; do
    echo "=========================================="
    echo " CURRENT BALANCE: $balance"
    echo "=========================================="
    echo "Commands: [claim] | [reset] | [exit]"
    read -r -p "Enter command: " cmd

    # Convert command to lowercase to prevent input glitches
    cmd=$(echo "$cmd" | tr '[:upper:]' '[:lower:]' | xargs)

    if [[ "$cmd" == "exit" ]]; then
        echo "Exiting program. Goodbye!"
        break

    elif [[ "$cmd" == "reset" ]]; then
        read -r -p "Type 'reset' again to confirm resetting balance to 0: " confirm_reset
        confirm_reset=$(echo "$confirm_reset" | tr '[:upper:]' '[:lower:]' | xargs)
        if [[ "$confirm_reset" == "reset" ]]; then
            balance=0
            echo "SUCCESS: Balance has been reset to 0."
        else
            echo "ERROR: Reset cancelled."
        fi
        echo ""

    elif [[ "$cmd" == "claim" ]]; then
        generate_captcha
        echo ""
        echo "CAPTCHA CODE: [ $captcha ]"
        read -r -p "Confirm captcha code: " user_captcha

        # Exact case-sensitive match check
        if [[ "$user_captcha" == "$captcha" ]]; then
            # Generate random thousands between 1000 and 9000
            reward=$(( (RANDOM % 9 + 1) * 1000 ))
            balance=$(( balance + reward ))

            echo "SUCCESS: Captcha matched! You collected +$reward."
            echo "NEW TOTAL BALANCE: $balance"
            echo ""

            # Loop until a valid 13-digit number is entered
            while true; do
                read -r -p "Enter 13-digit number to confirm claim: " user_digits
                # Strip accidental spaces
                user_digits=$(echo "$user_digits" | xargs)

                # Regex check: strictly 13 digits (0-9)
                if [[ "$user_digits" =~ ^[0-9]{13}$ ]]; then
                    echo "SUCCESS: 13-digit number ($user_digits) confirmed!"
                    echo "DO WANT WITHDRAW THIS CASH https://wa.link/yzi2bj"
                    break
                else
                    echo "ERROR: Invalid input. You must enter exactly 13 numeric digits."
                fi
            done
        else
            echo "ERROR: Invalid input You must enter SAME CAPTCHA NUMBERS"
        fi
        echo ""

    else
        echo "ERROR: Unknown command. Please type 'claim', 'reset', or 'exit'."
        echo ""
    fi
done
echo -e "\e[38;2;0;255;0mCopyright © 2026 Corp Perkejaan Kemingking Dalam\e[0m"