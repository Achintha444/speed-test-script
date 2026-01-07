# Speed Test Script

This repository contains a simple shell script, `speedtest_monitor.sh`, designed to monitor and log your internet speed at regular intervals. It is useful for tracking network performance over time and identifying connectivity issues.

## Features
- Runs internet speed tests automatically
- Logs results with timestamps
- Easy to schedule with cron or other schedulers

## Requirements
- Bash shell (macOS/Linux)
- [speedtest-cli](https://github.com/sivel/speedtest-cli) or a compatible speed test tool installed

## Usage
1. **Clone the repository:**
   ```sh
   git clone https://github.com/Achintha444/speed-test-script.git
   cd speed-test-script
   ```
2. **Make the script executable:**
   ```sh
   chmod +x speedtest_monitor.sh
   ```
3. **Run the script:**
   ```sh
   ./speedtest_monitor.sh
   ```
   By default, the script will run a speed test and log the results. You can edit the script to adjust the interval or logging behavior as needed.

## Scheduling with Cron
To run the script automatically at regular intervals, add a cron job. For example, to run every hour:

```
0 * * * * /path/to/speedtest_monitor.sh
```

## License
This project is licensed under the MIT License.

## Author
[Achintha444](https://github.com/Achintha444)
