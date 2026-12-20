Vultr VPS System Monitoring Script

A lightweight Bash monitoring script for Ubuntu-based Vultr VPS servers. It monitors essential system resources, logs usage statistics, and generates warnings when predefined thresholds are exceeded.

Features

- Disk Monitoring: Checks root filesystem disk usage.
- Memory Monitoring: Reports RAM utilization percentage.
- System Load: Monitors the 1-minute system load average.
- Uptime Reporting: Displays how long the server has been running.
- Threshold Alerts: Generates warnings when resource usage exceeds configured limits.
- Exit Status: Returns exit code "1" if a warning is detected and "0" if everything is within limits.
- Logging: Saves monitoring reports to "/var/log/vultr-monitor.log".
- Cron Scheduling: Supports automated monitoring every five minutes.

Requirements

- Ubuntu VPS hosted on Vultr.
- Bash shell.
- Standard Linux utilities: "df", "free", "awk", and "uptime".
- Root or sudo privileges for writing to the log file.

Installation

1. Create the script

nano vultr-monitor.sh

Copy the monitoring script into the file and save it.

2. Make it executable

sudo chmod +x vultr-monitor.sh

3. Run the monitoring script

sudo ./vultr-monitor.sh

4. View monitoring logs

sudo cat /var/log/vultr-monitor.log

Configuration

The following thresholds can be adjusted inside the script:

DISK_THRESHOLD=80
MEMORY_THRESHOLD=80
LOAD_THRESHOLD=2.0

Metric| Default threshold
Disk usage| 80%
Memory usage| 80%
System load| 2.0

A warning is generated when a metric exceeds its configured threshold.

Note: The load threshold is an absolute value, not a percentage. Consider your VPS CPU core count when configuring it.

Cron Scheduling

To automate monitoring every five minutes, open the root crontab:

sudo crontab -e

Add:

*/5 * * * * /bin/bash /root/vultr-monitor.sh

The script automatically appends each monitoring report to the log file.

Testing the Warning Mechanism

To intentionally trigger a warning, temporarily change the disk threshold:

DISK_THRESHOLD=1

Run the script:

sudo ./vultr-monitor.sh

Check its exit status:

echo $?

Expected output:

1

This confirms that the script detects a threshold violation and exits with a non-zero status.

You can inspect the warning in the log:

sudo tail -n 20 /var/log/vultr-monitor.log

Important: Restore the original threshold after testing.

Expected Log Output

====================================
Monitoring started: Sun Dec 20 10:54:00 IST 2026
Disk Usage: 45%
Memory Usage: 52%
System Load: 0.35
System Uptime: up 5 days, 3 hours
RESULT: All metrics within thresholds.

When a threshold is exceeded:

WARNING: Disk usage above 1%
RESULT: 1 warning(s) detected.
Monitoring completed with warnings.

Project Structure

vultr-monitor/
├── vultr-monitor.sh
└── README.md

Conclusion

This project provides a simple and automated way to monitor the health of a Vultr VPS. It helps identify resource usage issues, records monitoring results, and demonstrates automated warning and exit-code handling through cron scheduling.

The project can also serve as a foundation for more advanced VPS monitoring and alerting solutions.
