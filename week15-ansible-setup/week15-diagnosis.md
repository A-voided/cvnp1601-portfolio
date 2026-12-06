# Week 15 Break/Fix Diagnosis

## 1. State

The Ansible ping returned pong, which shows that Ansible was able to reach web01 and run a module on the host. Gathering Facts also completed successfully. The recap shows ok=1, changed=0, unreachable=0, and failed=1. This means one task completed, no changes were made, the host was reachable, and one task failed. The error specifically says Missing sudo password during the Install nginx task.

## 2. Root Cause

The most likely cause is a privilege escalation problem. The playbook needs elevated permissions to install nginx, but the account running Ansible does not have the required sudo password available. The connection and inventory are already working, so this is not an inventory or YAML syntax problem.

## 3. Remediation

I would avoid granting unrestricted passwordless sudo. Instead, I would create a root-owned helper script on web01 at /usr/local/sbin/install-nginx. The script would contain only the commands needed to update the package list and install nginx. I would make it owned by root and prevent the Ansible account from editing it.

I would then use visudo to create a rule in /etc/sudoers.d/ansible-nginx that allows the Ansible account to run only that script without a password:

tech3 ALL=(root) NOPASSWD: /usr/local/sbin/install-nginx ""

The file would have root ownership and 0440 permissions. The playbook would call the helper script using sudo -n instead of using unrestricted become privileges.

## 4. Verification

First, I would check the sudoers configuration on web01 using visudo -c and inspect the account's allowed commands with sudo -l. I would test that the account can run the approved helper without a password using sudo -n /usr/local/sbin/install-nginx. I would also test sudo -n /bin/sh and confirm that an unrelated root command is denied.

Second, I would run the updated playbook and confirm that nginx installs successfully. I would independently check the nginx service with systemctl is-active nginx and verify the webpage with curl. This checks both the granted permissions and the actual result of the automation.
