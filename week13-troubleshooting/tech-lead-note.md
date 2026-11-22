Week 13 Tech Lead Note
I handled the issues one at a time, starting with nginx, then checking disk space, and finally checking website ownership.
The nginx failure was caused by an incorrect listen value in the configuration. I changed "eighty" back to "80", ran nginx -t 
and restarted the service. The configuration test passed and systemctl is-active showed active.
The disk pressure was caused by the 500 MB test file created in /var/log. I checked disk usage 
identified the file with du, checked it with lsof, and used truncate to empty it. 
The file showed 0 bytes and available disk space returned to 6.0 GB.
The website ownership was changed to root:root during testing. 
The site still returned HTTP 200 OK because the existing permissions allowed nginx to read the files. 
I restored ownership to www-data:www-data and verified it with ls -la and curl.
After returning the server to service, I would monitor nginx status, journal logs, disk usage
and website response times to catch any problems early.
