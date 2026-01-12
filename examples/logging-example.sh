#!/usr/bin/env bash

# Example: Using nvm's logging and configuration features

# Source nvm
export NVM_DIR="${HOME}/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

echo "=== NVM Logging & Configuration Example ==="
echo ""

# Example 1: Enable trace logging
echo "1. Enabling trace logging..."
export NVM_TRACE=1
export NVM_LOG_TO_FILE=1
nvm --version
echo ""

# Example 2: Store user preferences
echo "2. Storing user preferences..."
nvm_set_config "my_preferred_node" "18.0.0"
nvm_set_config "auto_update" "true"
nvm_set_config "mirror" "https://nodejs.org/dist"
echo "   Stored preferences"
echo ""

# Example 3: Retrieve stored preferences
echo "3. Retrieving preferences..."
PREFERRED_NODE=$(nvm_get_config "my_preferred_node")
AUTO_UPDATE=$(nvm_get_config "auto_update")
echo "   Preferred Node: ${PREFERRED_NODE}"
echo "   Auto Update: ${AUTO_UPDATE}"
echo ""

# Example 4: View activity logs
echo "4. Recent activity from history log:"
if [ -f "$NVM_DIR/logs/history.log" ]; then
    tail -n 5 "$NVM_DIR/logs/history.log"
else
    echo "   No activity logged yet"
fi
echo ""

# Example 5: View daily changelog
echo "5. Daily changelog:"
if [ -f "$NVM_DIR/logs/changelog.log" ]; then
    tail -n 3 "$NVM_DIR/logs/changelog.log"
else
    echo "   No changes logged yet"
fi
echo ""

# Example 6: Manual logging
echo "6. Logging custom events..."
nvm_log_event "CUSTOM" "User ran logging example script"
nvm_log_daily_change "User explored nvm logging features"
echo "   Custom events logged"
echo ""

echo "=== Log File Locations ==="
echo "History:   $NVM_DIR/logs/history.log"
echo "Changelog: $NVM_DIR/logs/changelog.log"
echo "Traces:    $NVM_DIR/logs/trace-YYYY-MM-DD.log"
echo "Config:    $NVM_DIR/config"
