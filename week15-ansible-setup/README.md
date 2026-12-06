# Week 15 - Repeatable Server Setup with Ansible

## Purpose

This lab uses Ansible to configure a local Ubuntu web server. The goal was to create a repeatable setup that installs
nginx deploys a custom web page sets the correct ownership and permissions and 
makes sure the service is running and enabled.

## Requirements

- Ubuntu Linux
- Ansible Core
- Python 3
- Sudo privileges on the target system
- Internet access for installing nginx if it is not already installed

## Inventory

The inventory file is inventory.ini. It defines one host in the [web] group:

- cvnp1606lab - the local Ubuntu VMware lab machine
- ansible_connection=local - runs Ansible against the same machine without using SSH

## What the Playbook Does

The playbook is site.yml. It uses Ansible modules to:

1. Install nginx using the apt module.
2. Create /var/www/html with www-data ownership and 0755 permissions.
3. Copy files/index.html to /var/www/html/index.html with www-data ownership and 0644 permissions.
4. Make sure nginx is started and enabled at boot.

## Running the Playbook

Change into the project directory:

    cd ~/cvnp1601-portfolio/week15-ansible-setup

Check the inventory:

    ansible-inventory -i inventory.ini --list

Test Ansible connectivity:

    ansible web -i inventory.ini -m ping

Check playbook syntax:

    ansible-playbook -i inventory.ini site.yml --syntax-check

Preview changes without applying them:

    ansible-playbook -i inventory.ini site.yml --check

Run the playbook:

    ansible-playbook -i inventory.ini site.yml

## Verification

Check that nginx is active:

    systemctl is-active nginx

Check the HTTP response:

    curl -I http://localhost

Display the deployed page:

    curl http://localhost

The expected results are an active nginx service, an HTTP 200 OK response, and the custom HTML page.

## Evidence Reports

The reports directory contains the saved output from the first and second actual playbook runs:

- reports/first_run.txt
- reports/second_run.txt

The first run reported changed=1 because the custom page needed to be copied. The second run reported changed=0 because the system was already configured correctly. This demonstrates Ansible idempotency.

## Files Changed

- /var/www/html/index.html - deployed custom web page
- /var/www/html - web root directory permissions and ownership
- nginx package and service configuration - installed and enabled as needed

## Rollback and Cleanup

To remove the deployed page:

    sudo rm /var/www/html/index.html

To stop and disable nginx:

    sudo systemctl disable --now nginx

To remove nginx completely if it is no longer needed:

    sudo apt remove nginx nginx-common

Only run the cleanup commands if the web server is no longer needed.

## Troubleshooting

| Problem | What to Check |
|---|---|
| Host is unreachable | Check the inventory hostname and connection settings. Test with the Ansible ping module. |
| Privilege escalation failure | Check sudo access and the Ansible become settings. |
| YAML syntax error | Check indentation, spacing, and playbook syntax with --syntax-check. |
| Missing copy source | Confirm files/index.html exists relative to the playbook. |
| nginx fails to start | Check systemctl status nginx and journalctl -u nginx. |

## Why the Second Run Matters

Ansible is designed to keep systems in a desired state. The first run made one change by copying the HTML page. 
The second run made zero changes, showing that the playbook can be run again without unnecessarily
changing a system that is already configured correctly.
