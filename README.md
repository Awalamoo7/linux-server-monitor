# Linux Server Monitor

A Bash toolkit that monitors the health of a Linux server and generates automated reports.

## What it monitors

- Disk usage across all filesystems, warns when usage exceeds 80%
- Available memory, warns when it drops below a threshold
- CPU usage, warns when it spikes above a threshold
- Service status for nginx and PostgreSQL, warns if either goes down
- Log files for error patterns, counts errors and shows the most recent ones

## How it works

Five standalone scripts each handle one check. A main script runs all five and saves the combined output as a timestamped report in the logs directory. A cron job runs the main script every 2 hours.

## Scripts

- `disk_check.sh` - Checks filesystem usage with df, warns above threshold
- `mem_check.sh` - Checks available memory with free, warns below threshold
- `cpu_check.sh` - Checks CPU usage via top, warns above threshold
- `service_check.sh` - Loops through services and checks if they are active
- `log_check.sh` - Searches log files for errors, counts and shows recent ones
- `main_check.sh` - Runs all checks, saves a combined report to logs/

## Setup

1. Clone this repo to your server
2. Install nginx and PostgreSQL (or change the services in service_check.sh)
3. Create the logs directory: `mkdir -p ~/monitor/logs`
4. Make scripts executable: `chmod +x ~/monitor/*.sh`
5. Add a cron job: `sudo crontab -e` and add `0 */2 * * * bash /home/ubuntu/monitor/main_check.sh`

## What I would improve

- Send alerts to email or Slack instead of just writing to a file
- Move thresholds to a config file so they are easy to change in one place
- Add automatic service restart when a service is detected as down
- Add network connectivity checks
- Build a simple dashboard to view reports instead of reading log files

## Built with

Bash, awk, grep, sed, tail, cron, systemctl. First project in a DevOps learning roadmap.
