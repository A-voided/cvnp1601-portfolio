# Week 11 SSH Attack Summary

I found 18 failed SSH password attempts in the journal logs.

top source IP addresses:
192.168.126.129 - 8 attempts
192.168.126.2 - 7 attempts
192.168.126.1 - 3 attempts

I used journalctl, grep, and awk to find the failed attempts and pull out the source IP addresses. 
I used sort and uniq to count and rank the IPs.

My next step would be to review these IP addresses and check if the login attempts were expected. 
I would also keep an eye on the SSH logs for more failed attempts.
