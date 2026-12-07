# 🖥️ Linux Server Health Monitoring System

A lightweight Linux server monitoring project built using **Bash scripting, AWS EC2, Cron, GitHub and GitHub Actions**.

This project automatically monitors important Linux server health metrics and stores daily reports in log files. GitHub Actions validates the monitoring script whenever code is pushed to the repository.

## 📌 Project Overview

The Linux Server Health Monitoring System helps monitor the basic health of an Ubuntu server by checking CPU load, memory usage, disk usage, network interfaces and SSH service status.

The monitoring script runs automatically every 5 minutes using Cron.

## 🚀 Features

- CPU load monitoring
- Memory usage monitoring
- Disk space monitoring
- Network interface monitoring
- SSH service status monitoring
- Memory and disk threshold alerts
- Daily log file generation
- Automated execution using Cron
- Bash syntax validation
- ShellCheck code quality validation
- GitHub Actions CI workflow

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| AWS EC2 | Linux server hosting |
| Ubuntu | Operating system |
| Bash | Monitoring automation |
| Cron | Scheduled execution |
| Git | Version control |
| GitHub | Source code repository |
| GitHub Actions | CI automation |
| ShellCheck | Shell script validation |

## 🏗️ Project Architecture

```text
              AWS EC2 Instance
                     |
                  Ubuntu
                     |
             Bash Monitoring Script
                     |
       +-------------+-------------+
       |             |             |
      CPU           RAM           Disk
       |             |             |
       +-------------+-------------+
                     |
              Network Monitoring
                     |
               SSH Monitoring
                     |
               Health Report
                     |
               Daily Log Files
                     |
               Cron (Every 5 min)


             GitHub Repository
                     |
                Git Push
                     |
              GitHub Actions
                     |
             Bash Syntax Check
                     |
                ShellCheck
                     |
               CI Validation
```

## 📂 Project Structure

```text
linux-server-monitoring/
│
├── .github/
│   └── workflows/
│       └── monitoring.yml
│
├── scripts/
│   └── health-check.sh
│
├── logs/
│   └── health-YYYY-MM-DD.log
│
├── screenshots/
│   ├── github-actions-ci.png
│   ├── server-health-report.png
│   ├── memory-disk-monitoring.png
│   ├── cron-automation.png
│   └── project-structure.png
│
├── .gitignore
└── README.md
```

**Note:** Log files are excluded from Git using `.gitignore`. The screenshots listed above should be uploaded to the repository before their images are displayed in this README.

## ⚙️ Installation and Configuration

### 1. Clone the Repository

```bash
git clone https://github.com/chopadevivek07/linux-server-monitoring.git

cd linux-server-monitoring
```

### 2. Make the Script Executable

```bash
chmod +x scripts/health-check.sh
```

### 3. Run the Monitoring Script

```bash
./scripts/health-check.sh
```

### 4. View Monitoring Logs

```bash
cat logs/health-$(date +%F).log
```

## ⏰ Cron Automation

The monitoring script is scheduled to run automatically every 5 minutes.

Cron configuration:

```bash
crontab -e
```

Add this entry:

```cron
*/5 * * * * /home/ubuntu/linux-server-monitoring/scripts/health-check.sh >/dev/null 2>&1
```

Verify the scheduled job:

```bash
crontab -l
```

## 🔄 GitHub Actions CI Workflow

The project uses GitHub Actions to validate the Bash monitoring script whenever code is pushed to the `main` branch or a pull request targets `main`.

### CI Pipeline Steps

1. Checkout Repository
2. Check Bash Syntax
3. Install ShellCheck
4. Run ShellCheck

### Validation Commands

```bash
bash -n scripts/health-check.sh

shellcheck scripts/health-check.sh
```

A successful workflow confirms that the script passes Bash syntax validation and ShellCheck.

## 📊 Monitoring Output

The monitoring script generates reports containing:

- Hostname and execution date
- CPU load information
- Memory usage percentage
- Disk usage percentage
- Network interface information
- SSH service status
- Monitoring completion message

Memory and disk usage warnings are configured at an 80% threshold.

## 📸 Project Screenshots

### 1. GitHub Actions CI Pipeline

![GitHub Actions CI Pipeline](/img/Screenshot%20(1955).png)

### 2. Server Health Monitoring Report

![Server Health Report](/img/Screenshot%20(1949).png)
![Server Health Report](/img/Screenshot%20(1950).png)


### 3. Memory and Disk Monitoring

![Memory and Disk Monitoring](/img/Screenshot%20(1951).png)

### 4. Cron Automation

![Cron Automation](/img/Screenshot%20(1953).png)

### 5. Project Structure

![Project Structure](/img/Screenshot%20(1954).png)

## 🔮 Future Improvements

- Email notifications for critical alerts
- CPU usage threshold alerts
- Advanced system performance monitoring
- Monitoring multiple Linux servers
- Integration with Prometheus and Grafana

## 👨‍💻 Author

**Vivek Chopade**

GitHub: [@chopadevivek07](https://github.com/chopadevivek07)

Project Repository: [Linux Server Monitoring](https://github.com/chopadevivek07/linux-server-monitoring)

---

<<<<<<< HEAD
⭐ If you find this project useful, consider giving the repository a star!
=======
⭐ If you find this project useful, consider giving the repository a star!
>>>>>>> 25412f9a1c64514194065225dd0e2d7846e56ce5
