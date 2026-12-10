# Week 16 Final Project - Deploy Docker with Ansible

## Project Overview

This project uses Ansible to prepare a Linux host and deploy an Nginx web server inside a Docker container. 
The playbook installs Docker, enables the Docker service, creates persistent storage, and deploys the container.

## Prerequisites

- command to install ansible-galaxy collection install community.docker
- Ubuntu Linux host
- Ansible installed
- Docker installed or permission to install it
- Python Docker SDK
- community.docker Ansible collection
- sudo privileges for Docker and system administration

## Inventory

The inventory file is named `inventory.ini`.

It contains a `[web]` group with the host `cvnp1606lab`. The host uses `ansible_connection=local`, 
which tells Ansible to manage the local machine instead of connecting over SSH.


## Deployment

Run these commands from the project directory.

Check the inventory:

    ansible-inventory -i inventory.ini --list

Test Ansible connectivity:

    ansible web -i inventory.ini -m ping

Check playbook syntax:

    ansible-playbook -i inventory.ini site.yml --syntax-check

Preview changes:

    ansible-playbook -i inventory.ini site.yml --check

Deploy the service:

    ansible-playbook -i inventory.ini site.yml

## Expected Result

The first deployment should report successful tasks and changes:

    cvnp1606lab : ok=5 changed=3 unreachable=0 failed=0

A second deployment should report:

    cvnp1606lab : ok=5 changed=0 unreachable=0 failed=0

The second run shows that the playbook is idempotent because no additional changes are needed.

## Service Details

- Container name: `final-web`
- Docker image: `nginx:1.25-alpine`
- Host port: `8081`
- Container port: `80`
- Docker volume: `final-web-data`
- Restart policy: `unless-stopped`
- Service URL: http://localhost:8081

The Docker volume stores the web server content separately from the container.

## Verification

Check that the container is running:

    sudo docker ps

View container logs:

    sudo docker logs final-web

Inspect container configuration:

    sudo docker inspect final-web

Test the web service from the host:

    curl -I http://localhost:8081

A successful response should include:

    HTTP/1.1 200 OK

## Rollback Procedure

Before removing the container, preserve evidence of its current state.

Save the container list:

    sudo docker ps -a > reports/rollback-containers.txt

Save the container logs:

    sudo docker logs final-web > reports/rollback-logs.txt 2>&1

Save the container configuration:

    sudo docker inspect final-web > reports/rollback-inspect.json

Stop and remove the container:

    sudo docker stop final-web
    sudo docker rm final-web

The `final-web-data` volume is intentionally preserved. It can be reused if the service needs to be deployed again.

To restore the service, run the Ansible playbook again:

    ansible-playbook -i inventory.ini site.yml

## Cleanup Warnings

Do not remove the `final-web-data` Docker volume unless its contents are no longer needed.

Removing a container does not automatically remove its named volume. The volume is preserved so data can be reused during redeployment.

The following command permanently removes the volume and its stored data:

    sudo docker volume rm final-web-data

Only run it when you are certain the data is no longer needed.

## Troubleshooting

| Problem | Possible Cause | Solution |
|---|---|---|
| Ansible cannot connect | Inventory configuration issue | Check `inventory.ini` and run the Ansible ping test. |
| Playbook reports a syntax error | YAML formatting problem | Run the syntax check and correct the reported line. |
| Docker service is inactive | Docker is not running | Check with `sudo systemctl status docker`. |
| Container is not running | Container deployment problem | Check `sudo docker ps -a` and `sudo docker logs final-web`. |
| Port 8081 is unavailable | Another process is using the port | Check port usage before changing the configuration. |
| Web page does not respond | Container or web service issue | Check container status, logs, and run `curl -I http://localhost:8081`. |
