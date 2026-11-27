<p align="center"><img src="docs/banner.png" alt="Jira Worklog Scripts" width="100%"></p>

# Jira Worklog Scripts

Installs the cron jobs that log daily work to Jira and check which team members have logged their time.
All jobs run on Tunis time and write their output to `logs/`.

## Schedule

| When | Script | Purpose |
|---|---|---|
| Every day, 10:00 | `jira_worklog.sh` | Log the day's work |
| Monday to Friday, 11:00 | `jira_users_logged.sh` | Morning check of who has logged time |
| Monday to Friday, 15:00 | `jira_users_logged.sh` | Afternoon check |

## Usage

Place `jira_worklog.sh` and `jira_users_logged.sh` next to `setup_cron.sh`, then run:

```sh
chmod +x setup_cron.sh
./setup_cron.sh
```

The script backs up the current crontab to `existing_crontab.bak`, appends the jobs without creating duplicates,
and creates the `logs/` folder. Check the result with `crontab -l`.

## Requirements

macOS or Linux with `cron` and Bash.
