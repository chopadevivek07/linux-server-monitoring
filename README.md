
# Linux Server Health Monitoring System

A Bash-based Linux server monitoring project built on AWS EC2 Ubuntu with automated CI validation using GitHub Actions.

## Project Overview

This project monitors essential Linux server health metrics and identifies potential resource issues through configurable thresholds.

## Features

- CPU load monitoring
- RAM usage monitoring
- Disk usage monitoring
- Memory and disk usage warnings
- SSH service status checking
- Network interface monitoring
- Daily monitoring logs
- Automated Bash syntax validation
- ShellCheck code analysis using GitHub Actions

## Technology Stack

- AWS EC2
- Ubuntu Linux
- Bash Scripting
- Git and GitHub
- GitHub Actions
- ShellCheck

## Project Structure

```text
linux-server-monitoring/
├── .github/
│   └── workflows/
│       └── monitoring.yml
├── scripts/
│   └── health-check.sh
├── logs/
├── .gitignore
└── README.md
```

## How to Run

Clone the repository:

```bash
git clone https://github.com/chopadevivek07/linux-server-monitoring.git
```

Navigate to the project:

```bash
cd linux-server-monitoring
```

Give execution permission:

```bash
chmod +x scripts/health-check.sh
```

Run the monitoring script:

```bash
./scripts/health-check.sh
```

## GitHub Actions CI Pipeline

The GitHub Actions workflow automatically:

1. Checks out the repository.
2. Validates Bash syntax.
3. Installs ShellCheck.
4. Analyzes the monitoring script.

The workflow runs on pushes and pull requests targeting the main branch.

## Future Improvements

- Automated monitoring using Cron
- CPU usage threshold alerts
- Email notifications
- Improved error handling
- Secure AWS EC2 integration
- Monitoring dashboards

## Author

Vivek Chopade

GitHub: https://github.com/chopadevivek07

