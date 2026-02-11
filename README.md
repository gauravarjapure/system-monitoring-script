# System Monitoring and Alerting Script

A shell script that monitors Linux system resources and alerts when usage exceeds defined thresholds.

## Features
- Disk usage monitoring
- Memory usage monitoring
- Displays top CPU and memory consuming processes
- Logs alerts to file
- Customizable thresholds

## File Structure
system-monitoring-script/
├── system_monitor.sh
├── README.md
└── logs/monitor.log

## Threshold Configuration
Edit inside script:

DISK_THRESHOLD=80  
MEM_THRESHOLD=75  

## Usage

Make script executable:

chmod +x system_monitor.sh

Run script:

./system_monitor.sh

## Sample Output

Disk usage is normal: 45%  
Memory usage is normal: 60%  

Top 5 CPU Consuming Processes:
PID   PPID  CMD        %CPU  %MEM

ALERT: Disk usage is 85% (Threshold: 80%)

## Logs

Alerts stored in:

logs/monitor.log

## Future Improvements
- Email alerts
- Slack webhook integration
- CPU threshold alerts
- Cron job scheduling

