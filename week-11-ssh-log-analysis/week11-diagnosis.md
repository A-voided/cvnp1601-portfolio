Week 11 Break/Fix Diagnosis

1. State

The trainee only checked /var/log/auth.log with grep.
The count of 42 only covers that one file.
The IP address command also only searched that same file.

The ls output shows there are other log files:
auth.log.1
auth.log.2.gz
auth.log.3.gz

I believe these are rotated logs. 
The older files may contain failed SSH attempts that were not included in the trainee's count.

2. Root Cause

The main problem is that the trainee did not check the rotated log files. 
The commands only searched the current auth.log file and missed older log data.
Because of this, the total of 42 does not show the full amount of activity across the available logs. 
The trainee does not have enough information to say the activity has slowed down or stopped.

3. Remediation

The first step is to search all the available auth.log files, including the compressed ones.
Run this command to count all failed password entries:

sudo zcat -f /var/log/auth.log* | grep -c "Failed password"
Then run this command to rank the source IP addresses:

sudo zcat -f /var/log/auth.log* | grep "Failed password" | awk '{for (i=1; i<=NF; i++) if ($i=="from") {print $(i+1); break}}' | sort | uniq -c | sort -rn | head -10

The zcat -f command reads both regular and compressed log files. 
This gives a more complete count using all the available rotated logs.

4. Verification

I would verify the total in two ways.
First, count all failed password entries from the available log files using grep and wc:

sudo zcat -f /var/log/auth.log* | grep "Failed password" | wc -l

Second, add up the counts from the ranked IP address results and compare that number to the first total.
The totals should match if the pipeline is extracting an IP address from every failed password entry.
I would also compare the results with the SSH journal using journalctl to check for additional recorded activity and 
differences in log coverage.

Security Note

One pipeline against one log file is not enough to prove that an attack has slowed down or stopped. 
Older rotated logs may contain activity that was missed.
Before reporting a trend to the lead, I would check all available rotated logs, the SSH journal, 
and any other relevant authentication records. 
I would also look at the dates and times of the events to see whether activity is actually increasing or decreasing.
