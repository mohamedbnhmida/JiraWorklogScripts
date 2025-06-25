#!/bin/bash

# Set up paths
CURRENT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_DIR="$CURRENT_DIR/logs"
WORKLOG_SCRIPT="$CURRENT_DIR/jira_worklog.sh"
USERS_LOG_SCRIPT="$CURRENT_DIR/jira_users_logged.sh"

# Create logs directory if it doesn't exist
mkdir -p "$LOG_DIR"

# Cron jobs content
CRON_CONTENT=$(cat <<EOF
# Main worklog (10:00 AM daily)
0 10 * * * TZ=Africa/Tunis /bin/bash "$WORKLOG_SCRIPT" >> "$LOG_DIR/jira_worklog_cron.log" 2>&1
# Users logged check (11:00 AM Mon–Fri)
0 11 * * 1-5 TZ=Africa/Tunis /bin/bash "$USERS_LOG_SCRIPT" >> "$LOG_DIR/jira_users_logged_am.log" 2>&1
# Users logged check (3:00 PM Mon–Fri)
0 15 * * 1-5 TZ=Africa/Tunis /bin/bash "$USERS_LOG_SCRIPT" >> "$LOG_DIR/jira_users_logged_pm.log" 2>&1
EOF
)

# Backup current crontab
crontab -l > "$CURRENT_DIR/existing_crontab.bak" 2>/dev/null

# Combine existing crontab and new entries (if not already added)
(
  crontab -l 2>/dev/null
  echo "$CRON_CONTENT"
) | sort | uniq | crontab -

echo "✅ Cron jobs set up successfully."
echo "📁 Logs will be saved in: $LOG_DIR"
