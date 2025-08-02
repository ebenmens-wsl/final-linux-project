# Automated Package Update System

---

## Project Overview

This project automates updating and upgrading software packages on an Ubuntu-based Linux system using the Advanced Package Tool (APT).

A Bash script runs system updates, logs all activity, and is scheduled with `cron` to run weekly. This keeps the system secure, up to date, and saves time by automating manual tasks.

---

##  Key Concepts Applied

- **apt:** Linux package manager for installing and upgrading software (Week 3).  
- **bash scripting:** Automates tasks with variables, control flow, and output redirection (Week 3).  
- **chmod:** Makes scripts executable (`chmod +x`) (Week 4).  
- **Output redirection:** `>>` appends output; `2>&1` merges errors into output (Week 2).  
- **mkdir:** Creates directories for project structure (Week 1).  
- **tail, cat:** Inspect logs for debugging and auditing (Week 2).  
- **Logs:** Stored at `~/myproject/logs` and system logs at `/var/log/apt/`.

---

##  Script Overview

- Uses Bash (`#!/bin/bash`)  
- Logs updates with timestamps to `~/myproject/logs/update.log`  
- Runs `apt update` and `apt upgrade` commands  
- Redirects both output and errors to log file  
- Exits early on failure for safety

---

##  How to Run the Script

- Create and edit the script file:  
 `nano ~/myproject/scripts/update_system.sh`  
-  Make it executable
 `chmod +x ~/myproject/scripts/update_system.sh`
- Run it manually
 `~/myproject/scripts/update_system.sh`
- Check the log output
 `tail ~/myproject/logs/update.log`

---

##  Automating with Cron

- Schedule script with cron by editing crontab:
 `crontab -e `
- Add the following line to run every Sunday at 2 AM:
 `0 2 * * 0 /home/eben/myproject/scripts/update_system.sh `
- Save and confirm cron jobs with:
 `crontab -l `

---

##  Viewing System Logs (Auditing)

Use these command to view the official system logs of package operations:

 `cat /var/log/apt/history.log `

---

## Email Alerts (Optional)
To receive email alerts on update failures, add this line in your script (replace with your email):

 `echo "System update failed!" | mail -s "Update Failure Alert" your.email@example.com `

Make sure mailutils is installed:
 `sudo apt install mailutils -y `

---

##  Project Structure
~/myproject/
├── scripts/
│   └── update_system.sh
├── logs/
│   └── update.log
└── docs/
    └── project_readme.md
