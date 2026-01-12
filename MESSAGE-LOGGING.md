# Message Logging System

A simple system to log your messages, ideas, and conversations locally.

## Scripts

### 1. `log-message.sh` - Quick Message Logging

Log a message quickly from command line:

```bash
./log-message.sh "your message here"
./log-message.sh --type=idea "new feature idea"
./log-message.sh --type=bug "found an issue"
./log-message.sh --type=todo "remember to do this"
```

**Message Types:**

- `MESSAGE` (default)
- `IDEA`
- `BUG`
- `QUESTION`
- `NOTE`
- `TODO`

### 2. `view-messages.sh` - View Your Logs

View your logged messages with various filters:

```bash
# View all messages
./view-messages.sh

# View today's messages only
./view-messages.sh --today

# Filter by type
./view-messages.sh --type=idea

# Last 10 messages
./view-messages.sh --last=10

# Combine filters
./view-messages.sh --today --type=bug
```

### 3. `auto-log-conversation.sh` - Interactive Logger

Interactive conversation logging:

```bash
./auto-log-conversation.sh
```

Then type your messages. Commands available:

- `/type <TYPE>` - Change message type
- `/show` - Show recent messages
- `/quit` - Exit

## Log Files

All logs are stored in `~/.nvm/logs/`:

- **messages.log** - All your messages with timestamps and types
- **conversation-YYYY-MM-DD.log** - Daily conversation logs
- **conversations.log** - Summary of conversation dates

## Examples

### Log a quick idea

```bash
./log-message.sh --type=idea "Add dark mode to the UI"
```

### Log this conversation

```bash
./log-message.sh "User: Add tracing to current workspace"
./log-message.sh "AI: Implemented comprehensive logging system"
./log-message.sh "User: Leave the logging for the AI agent on"
./log-message.sh "AI: Enabled auto-logging by default"
```

### Start interactive logging

```bash
./auto-log-conversation.sh
# Then type your messages interactively
```

### View your work from today

```bash
./view-messages.sh --today
```

## Integration with nvm logging

These message logs integrate seamlessly with nvm's existing logging:

- nvm traces: `~/.nvm/logs/trace-YYYY-MM-DD.log`
- nvm history: `~/.nvm/logs/history.log`
- Your messages: `~/.nvm/logs/messages.log`

Everything in one place for easy review!

## Privacy

All logs are stored locally in your `~/.nvm/logs/` directory. Nothing is sent anywhere.
