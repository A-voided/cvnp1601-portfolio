# Tech Lead Note - Week 15

This lab uses Ansible to set up and maintain a local Ubuntu web server. 
I created an inventory file to define the web host and a playbook to install nginx, create the web directory, 
copy a custom HTML page, set ownership and permissions, and make sure the service is running and enabled.

I used Ansible modules instead of manually running each configuration command. 
This makes the setup easier to repeat and helps keep the server in the expected state. 
I tested the inventory, checked the playbook syntax, and ran it in check mode before applying the changes.

After the first run, I verified nginx was active and that the webpage returned an HTTP 200 response. 
I then ran the playbook a second time. The first run reported one change, while the second reported zero changes. 
This showed that the playbook was idempotent and did not make unnecessary changes when the server was already 
configured correctly.
