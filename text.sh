#!/data/data/com.termux/files/usr/bin/bash
echo "Hello World 1"
read -p "Press Enter or type a reply to continue: " user_input

if [ -n "$user_input" ]; then
    echo "You said: $user_input"
fi

echo "Hello World 2"
