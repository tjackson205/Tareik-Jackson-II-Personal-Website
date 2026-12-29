# Linux Health Monitor

A Bash script that checks CPU, memory, root disk usage, reachability of 8.8.8.8, and the Ubuntu cron service. Each run prints a report and appends it to `logs/health_YYYY-MM-DD.log`.

## Run on Ubuntu

Use a system with Bash, systemd, cron, procps, iputils-ping, coreutils, grep and awk. From the root of this repository, run

```bash
cd linux-health-monitor
./scripts/monitor.sh
```

The script estimates CPU use from the second sample of top, calculates memory use from available RAM, and checks the filesystem mounted at /. Each resource triggers a warning at 80% or higher. Change the three threshold variables at the top of the script to tune the limits.

A failed ping or inactive cron service also triggers WARNING. A blocked ping can occur even with working internet access. Warnings appear in the report and log. A stopped cron daemon cannot schedule its own health check.

## Schedule every five minutes

Run the script once to create the logs directory. If you cloned this repository into ~/personal-projects, add this line with `crontab -e`. Adjust both paths for other locations.

```cron
*/5 * * * * "$HOME/personal-projects/linux-health-monitor/scripts/monitor.sh" > /dev/null 2>> "$HOME/personal-projects/linux-health-monitor/logs/cron_errors.log"
```

Use `crontab -l` to check the schedule. From the project directory, inspect recent entries with

```bash
tail -n 30 "logs/health_$(date +%F).log"
```

## Test results

- [Healthy report](screenshots/healthy.webp) shows all three resources below their limits.
- [Log history and warning test](screenshots/warning.webp) shows consecutive reports and a warning at 24.97% memory use after lowering the RAM threshold to 10%.
- [Scheduled run](screenshots/cron.webp) shows the original standalone installation and a healthy report at 00:20:01 after restoring the threshold.

Generated logs stay local. The script creates a daily file and leaves retention to the operator.

## Author

Tareik Jackson II
