# Week 12 Break/Fix Diagnostic

## 1. State
- crontab -l: Shows a valid PATH and a daily 6:00 AM job running health_report.sh.
- ls -la ~/reports/health_*.log: Last report was saved on Jul 18 at 06:00.
- date: Current time is Wed Jul 22 09:14:02 UTC 2026 (4 days later).
- ps -eo pid,etime,cmd: PID 4821 (health_report.sh) and PID 4822 (vmstat 1)
  have been running for 3 days, 3 hours, and 14 minutes (since Jul 19 at 06:00).

## 2. Root Cause
The vmstat command inside health_report.sh is missing a sample count (it says
"vmstat 1" instead of "vmstat 1 5"). Without a count, vmstat runs forever
every 1 second and never exits. The Jul 19 6:00 AM cron run hung permanently on
vmstat 1. The trainee's PATH theory is wrong because PATH is already set in
crontab and cron successfully found and started vmstat.

## 3. Remediation
1. Kill the hung processes:
   kill 4821 4822
2. Edit ~/scripts/health_report.sh and change "vmstat 1" to "vmstat 1 5" so it
   exits after 5 samples.

## 4. Verification
1. Run "ps -eo pid,etime,cmd | grep -E 'health_report|vmstat'" to confirm no
   hung processes remain, then run "bash ~/scripts/health_report.sh" and verify
   it finishes in about 5 seconds.
2. Run "ls -la ~/reports/" and "tail -n 30 ~/reports/health_*.log" (and check
   health_cron.log after the next cron run) to confirm a complete report with
   today's date was generated.

## Security Note
A monitoring script that stalls silently creates a blind spot. Operators who
assume "no alerts means everything is fine" will miss real problems like full
disks or unauthorized ports, creating false confidence that is worse than
having no automated monitoring at all.
