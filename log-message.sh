#!/usr/bin/env bash

# Message Logger - Save your interactions and thoughts
# Usage: 
#   log-message.sh "your message here"
#   log-message.sh --type=idea "new feature idea"
#   log-message.sh --type=bug "found an issue"

LOG_DIR="${NVM_DIR:-$HOME/.nvm}/logs"
MESSAGE_LOG="${LOG_DIR}/messages.log"
CONVERSATION_LOG="${LOG_DIR}/conversations.log"

mkdir -p "${LOG_DIR}"

# Parse arguments
MESSAGE_TYPE="MESSAGE"
MESSAGE=""

while [ $# -gt 0 ]; do
    case "$1" in
        --type=*)
            MESSAGE_TYPE="${1#*=}"
            MESSAGE_TYPE=$(echo "$MESSAGE_TYPE" | tr '[:lower:]' '[:upper:]')
            shift
            ;;
        --type)
            MESSAGE_TYPE="$2"
            MESSAGE_TYPE=$(echo "$MESSAGE_TYPE" | tr '[:lower:]' '[:upper:]')
            shift 2
            ;;
        *)
            MESSAGE="$*"
            break
            ;;
    esac
done

if [ -z "$MESSAGE" ]; then
    echo "Usage: $0 [--type=TYPE] <message>"
    echo ""
    echo "Types: message (default), idea, bug, question, note, todo"
    exit 1
fi

TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
DATE=$(date '+%Y-%m-%d')

# Log to messages file
echo "[${TIMESTAMP}] [${MESSAGE_TYPE}] ${MESSAGE}" >> "${MESSAGE_LOG}"

# Log to daily conversation file
echo "[${TIMESTAMP}] ${MESSAGE}" >> "${LOG_DIR}/conversation-${DATE}.log"

# Update summary
if ! grep -q "^${DATE}" "${CONVERSATION_LOG}" 2>/dev/null; then
    echo "${DATE}: New conversation logged" >> "${CONVERSATION_LOG}"
fi

echo "✅ Logged: [${MESSAGE_TYPE}] ${MESSAGE}"
echo "📁 Saved to: ${MESSAGE_LOG}"
