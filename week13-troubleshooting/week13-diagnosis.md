Week 13 - Break/Fix Diagnosis

1. State

systemctl start nginx failed because something was already using port 80.

systemctl status showed nginx as failed, but that does not mean the website was completely down.

The journal showed that nginx could not bind to port 80 because the address was already in use.

curl returned HTTP 200 OK, which means the website was still responding.

ss showed that PID 1043 was still listening on port 80.

ps showed that PID 1043 was an nginx worker process with PPID 1. This means it was left running after its original parent 
process was killed.

2. Root Cause

The previous technician used kill -9 instead of properly stopping nginx through systemctl. This likely left an orphaned worker 
process running and holding port 80.

When systemd tried to start nginx again, it could not use that port because the old worker was still there.

3. Remediation

First I would stop the leftover process gracefully using:

sudo kill -TERM 1043

Then check if port 80 is free:

sudo ss -tlnp | grep :80

If the port is free, start nginx again:

sudo systemctl start nginx

4. Verification

I would check the service with:

systemctl is-active nginx

Then check the website response with:

curl -I http://localhost

I would expect nginx to show active and the website to return HTTP 200 OK.

Security Note

A service manager showing failed does not always mean the website is down. There could still be an unmanaged process running 
and serving requests.Checking which process is listening on the port and testing the website helps identify what is actually 
happening before making changes.Killing processes without understanding what they do can leave behind problems that make 
troubleshooting harder.

