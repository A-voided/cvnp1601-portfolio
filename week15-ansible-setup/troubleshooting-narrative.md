# Week 15 Troubleshooting Narrative

## 1. What went wrong or could have gone wrong?

One issue that could happen during this setup is Ansible failing to connect to the target or not having the permissions
needed to install packages and change system files. A problem with the YAML structure or a missing source file could 
also prevent the playbook from running correctly.

## 2. What evidence did I check first?

I checked the Ansible version, inventory, and ping response first to make sure Ansible was installed and could 
communicate with the defined host. I also used the syntax check and check mode before running the playbook to catch
problems before applying changes.

## 3. What did I try?

I created an inventory with the web group and configured the playbook to use Ansible modules for installing nginx, 
managing the web directory, copying the HTML page, and starting the service. I ran the playbook in check mode before 
doing the actual run.

## 4. What fixed the problem or what would I try?

The playbook completed successfully on the local Ubuntu machine. If it had failed, I would check the error message first,
verify the inventory and file paths, and check sudo permissions if privilege escalation failed. 
I would correct the cause before running the playbook again.

## 5. How did I verify the result?

I checked that nginx was active using systemctl and used curl to confirm the server returned HTTP 200 OK and displayed
my custom HTML page. I also ran the playbook a second time and confirmed it reported changed=0 and failed=0.

## 6. What is the security or reliability impact?

Using Ansible makes server setup more consistent and easier to repeat. Setting the correct ownership and permissions 
helps protect the web directory, while checking the playbook before applying changes reduces mistakes. 
The second run also showed that the playbook does not make unnecessary changes when the server is already configured 
correctly.
