#!/usr/bin/env bash

# Auto Conversation Logger
# This script helps you log conversations interactively

LOG_DIR="${NVM_DIR:-$HOME/.nvm}/logs"
mkdir -p "${LOG_DIR}"

echo "=== Conversation Logger ==="
echo "Type your messages (one per line)"
echo "Commands:"
echo "  /type <TYPE>  - Change message type (default: MESSAGE)"
echo "  /show         - Show recent messages"
echo "  /quit         - Exit"
echo ""

MESSAGE_TYPE="MESSAGE"

while true; do
    echo -n "[${MESSAGE_TYPE}] > "
    read -r INPUT
    
    if [ -z "$INPUT" ]; then
        continue
    fi
    
    case "$INPUT" in
        /quit|/exit|/q)
            echo "Goodbye!"
            break
            ;;
        /type*)
            NEW_TYPE=$(echo "$INPUT" | awk '{print $2}' | tr '[:lower:]' '[:upper:]')
            if [ -n "$NEW_TYPE" ]; then
                MESSAGE_TYPE="$NEW_TYPE"
                echo "Changed type to: ${MESSAGE_TYPE}"
            fi
            ;;
        /show)
            echo ""
            echo "=== Recent Messages (last 5) ==="
            tail -n 5 "${LOG_DIR}/messages.log" 2>/dev/null || echo "No messages yet"
            echo ""
            ;;
        /help)
            echo ""
            echo "Commands:"
            echo "  /type <TYPE>  - Change message type"
            echo "  /show         - Show recent messages"
            echo "  /quit         - Exit"
            echo ""
            ;;
        *)
            # Log the message
            ./log-message.sh --type="${MESSAGE_TYPE}" "$INPUT"
            ;;
    esac
done
