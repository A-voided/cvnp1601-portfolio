Week 11 Tech Lead Note

This week I reviewed the SSH journal logs using
journalctl and also checked /var/log/auth.log.
I found 18 failed password events in the journal.

The highest source IP was 192.168.126.129 with
8 attempts, followed by 192.168.126.2 with 7
and 192.168.126.1 with 3.

The command I used to prove the ranking was:

sudo journalctl -u ssh --no-pager | grep "Failed password" | awk '{for (i=1; i<=NF; i++) if ($i=="from") {print $(i+1); break}}' | sort | uniq -c | sort -rn | head -10

I learned that checking only one log file can
miss activity because older logs may be rotated
or compressed.

I would also review all available
authentication logs, checking whether the
source IPs are expected, and escalating any
suspicious repeated login attempts to the
security team.
