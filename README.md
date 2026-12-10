# CVNP1601 Linux Administration Portfolio

Coursework and evidence for CVNP1601. One folder per week.

Portfolio card WEEK 1

I Am able to use commands such as grep find head wc to locate files filer logs and document findings while recoginzing file/directory permissions and security boundaries.

Portfolio card WEEK 2

I am able to use text processing commands such as grep and awk to extract, filter, and organize information from Linux files and logs. I also learned how to use vim and nano for editing files and how to redirect command output into files.

Week 2 included working with /etc/passwd and /var/log/auth.log, using commands such as grep, awk, head, and output redirection to collect and document system information.

Portfolio card WEEK 3

Ticket CVNP1601-W3-003

Submitted by: Engineering Manager

Affected system: Linux user account, developers group, sudoers policy

Request: Provision devuser with membership in the developers group and targeted service restart access.

Business impact: Medium

Security consideration: Full sudo access would give the account more privileges than required. The sudo rule must allow one exact service action while denying unrelated privileged actions.

Week 3 Progress

Confirmed the lab host was cvnp1606lab
Confirmed the working account was james
Confirmed the working directory was /home/james
Checked current group membership
Created the week03-provisioning directory
Created a screenshots directory for evidence
Created an evidence collection script
Made the script executable using chmod +x
Inspected /etc/passwd
Inspected /etc/shadow for the root entry
Created the devuser account
Verified the devuser account using id devuser
Initially created a misspelled devlopers group
Corrected the group name to developers
Added devuser to the developers group
Verified the group membership
Began configuring restricted sudo access
Used visudo to edit the sudoers configuration
Tested sudo permissions with sudo -l -U devuser
Found that the initial sudo rule was not being recognized
Inspected /etc/sudoers to troubleshoot the configuration
Removed the test devuser account and developers group to rebuild the configuration cleanly

Week 3 Troubleshooting

Several command and path errors occurred during setup and were corrected.

Examples included:

passwrd instead of passwd
desuser instead of devuser
devlopers instead of developers
Incorrect spacing when running commands
Testing sudo access before confirming the sudoers rule was being recognized

These errors were used as troubleshooting opportunities to identify the correct command syntax and verify changes before continuing.

Current Status

The Week 3 provisioning process is being rebuilt from a clean state.

Portfolio card WEEK 4

Access Lockdown and ACL Audit

Week 4 focused on Linux access control, file permissions, and access control lists. I worked with ACLs to inspect and document permissions on the /project directory.

I used getfacl to view the ACL configuration for /project and redirected the output into an audit file using >>. This created an ACL audit record that can be used as evidence of the current access configuration.

Week 4 also included reviewing access permissions and identifying how Linux permissions and ACLs can be used to control access to files and directories. The goal was to make sure users have only the access they need while documenting the permissions for troubleshooting and security review.

Portfolio card WEEK 5

I am able to install and configure nginx, enable it to start automatically at boot, verify that it is running, and use a Bash script to automate the setup and check for failures.

AI Tool Use Statement

I used AI to help organize and explain the Bash script requirements and review the commands used for installing, enabling, starting, and verifying nginx. I changed and verified the script myself and tested the commands on the Linux system. I can explain the shebang, apt update, apt install, systemctl enable --now, systemctl is-active, systemctl is-enabled, $? and exit 1 without AI help.

AI assistance was used throughout this portfolio as a learning and troubleshooting aid. AI was used to explain Linux commands and concepts, help identify command errors, provide step-by-step guidance, and assist with organizing the documentation and progress logs.

All commands and configuration changes documented in this portfolio were performed and verified in the Linux lab environment. AI assistance was used to support the learning process rather than replace hands-on work.


Portfolio card WEEK 6

I am able to create a Bash backup script that backs up /etc, uses variables, creates timestamped archives, 
and records backup activity in a log. I also learned how to use if statements and exit codes to detect when a 
backup fails and how Git can be used to track changes to scripts.

AI tool use

I used AI to help understand Bash scripting, troubleshooting, and how to organize the backup script. 

Portfolio card Week 7 Server Hardening

This week I worked on securing SSH access and setting up a firewall. I created an SSH key and configured the system to 
use public key authentication instead of password authentication. I also enabled UFW and allowed SSH so remote access 
would continue working.

I set secure permissions on my SSH files and hardening script and checked for world-writable files in my home directory.
One issue I found was that another SSH configuration file was still allowing password authentication. I fixed it and 
verified the final settings.

This lab helped me understand why checking the effective configuration matters and why security changes need to be 
tested carefully to avoid losing access.

Week 7 — Server Hardening

Configured SSH key authentication, disabled password-based SSH login, enabled UFW with secure default rules, and set 
restrictive permissions on SSH files. Troubleshot an SSH configuration override and verified the final security 
settings.

AI Use Statement

I used AI for some guidance while working through the Week 7 server hardening tasks. It helped me understand SSH 
settings, troubleshoot why password authentication was still enabled, and organize my notes. 
I ran the commands myself and checked the results in the lab to make sure the settings were correct.

Week 8 Cron Automation

This project uses cron to run a weekly disk usage report, generate timestamped log entries, capture errors, and 
provide verifiable evidence that automated system monitoring completed successfully.

AI Tool Use Statement

I used AI as a learning and troubleshooting resource while completing this lab. All cron jobs, scripts, testing, 
log verification, and documentation were completed and verified by me in the Linux VM. I can explain the cron schedule,
log redirection, and the commands used to verify successful job execution.


Portfolio card WEEK 9

This week I practiced finding processes using too much CPU and stopping them safely. 
I used commands like ps, pgrep, top, and kill to check running processes and understand how process ownership affects permissions.

I also troubleshot an nginx startup failure by checking the service status and journal logs. 
The problem was an invalid directive in the nginx configuration file. 
I removed it, tested the configuration, restarted nginx, and verified that it was running again.

This helped me understand why it is important to check logs, process ownership, and permissions before trying to force a process to 
stop or restarting a service.

AI Tool Use Statement

I used AI for guidance with Linux commands, troubleshooting, and organizing my documentation. I ran the commands in the lab myself, 
checked the output, fixed the nginx configuration, and verified the service status.


Portfolio Card – Week 10

Ticket: CVNP1601-W10-010

Topic: Network Diagnosis and Troubleshooting

This week I worked with Ubuntu networking and learned how to diagnose connectivity problems. 
I practiced checking network interfaces routing tables, default gateways, listening ports, and SSH.

I tested external IP connectivity and DNS resolution and documented the results. 
I also worked through a break/fix scenario involving multiple default routes and learned 
how route metrics affect which gateway is selected.

Skills Practiced

Network interface diagnosis

Routing and default gateways

IP and DNS connectivity testing

Listening ports and SSH troubleshooting

Network evidence collection

Troubleshooting documentation

AI Use

AI was used as a learning aid to help understand commands and troubleshoot problems.

Week 11 portfolio card 
I can analyze SSH logs using grep, awk, sort, and uniq to count failed login attempts, rank source IPs, 
and identify possible security issues.
AI Tool Use

AI Usage
I used AI to help understand the SSH log commands and
troubleshoot my pipeline. I verified the log results,
checked the AWK fields, and ran both the working and
broken pipelines myself. I can explain how sort puts
matching IP addresses together so uniq -c can count
them correctly without AI help.

Week 12
I built an automated Linux health report script that logs hostname, timestamp, disk, inode, memory, load, vmstat, 
and listening-port metrics to timestamped files on a daily cron schedule.

AI Use Statement
I used Google's AI during this lab to test its capabilities while
structuring my bash script, troubleshooting cron scheduling and tail
command syntax, and drafting my documentation, verifying all commands
and outputs directly on my lab VM.

Week 13 portfolio card
I can troubleshoot Linux service, disk space, and ownership problems
by checking evidence, fixing one issue at a time, and verifying results.

AI Usage
I used AI to help understand troubleshooting commands and organize my
documentation. I verified the commands and results myself on my lab VM.
I can explain how journalctl helped find the nginx error, how truncate
cleared the test file, and why the website still worked after ownership
was changed.

Week 14 portfolio card
I can deploy and manage Docker containers by setting up images, port
mappings, named volumes, and restart policies, then checking logs and
testing services to make sure they work.

AI Usage
I used AI to help understand Docker commands, troubleshoot container
settings, and organize my documentation. I verified the commands and
results myself on my lab VM. I can explain how Docker port mapping
worked, why the named volume was used, and how an application listening
on 127.0.0.1 can prevent outside connections from reaching it.

Week 15

I used Ansible to automate Linux server setup by installing nginx, deploying a webpage, managing permissions, 
and verifying the service. I also tested the playbook a second time to confirm it made no changes.

AI Usage
I used AI during this lab to help understand how Ansible works, build the playbook, 
and work through commands and errors as I went. I also used it to help organize my documentation. 
I ran the playbook and verified the results myself on my Ubuntu lab machine.
I can explain how the playbook works and how I verified that it could run again without making unnecessary changes.

Week 16 Portfolio card 

This week I built a version-controlled Ansible deployment that prepares a Linux host, deploys an Nginx Docker container with persistent 
storage and a restart policy, verifies it with Docker logs and curl, and documents rollback for another administrator.

AI Usage Statement 
I used AI to help understand Ansible tasks, organize the playbook, and write project documentation. 
I ran the commands myself and verified the deployment using Ansible syntax checking, check mode, 
two playbook runs, Docker inspection, container logs, and curl. I can explain how the playbook installs Docker, 
creates the persistent volume, deploys the container, and how the second run showing changed=0 proves idempotency.
