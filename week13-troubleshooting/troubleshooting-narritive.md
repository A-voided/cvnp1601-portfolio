Week 13 Troubleshooting Narrative

1. What went wrong?
Nginx had a configuration error because the listen port said "eighty" instead of "80". I also checked a simulated disk space 
issue and website ownership problem.

2. What evidence did you check first?
I checked the nginx status and journal logs before making changes. I checked disk space before creating the test file and used 
ls and curl to check website ownership and access.

3. What did you try?
I corrected the nginx configuration, checked the disk usage, used lsof to check the test file, and tested the website after 
changing its ownership.

4. What fixed it?
Correcting the listen port fixed nginx. Using truncate emptied the test file and restored the available disk space. I restored 
the website ownership to www-data:www-data.

5. How did you verify the result?
I used nginx -t and systemctl is-active to verify nginx. I used df to check disk space, ls -la to check ownership, and curl to 
confirm the website returned HTTP 200 OK.

6. What was the security or reliability impact?
Collecting evidence before making changes helped prevent guessing. Changing permissions or ownership without checking can cause 
access problems. Making one change at a time and verifying the result helps keep services reliable.
