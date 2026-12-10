# Week 16 Final Evidence Report
Project: Deploy Docker with Ansible
Hostname: cvnp1606lab
Timestamp: December 10, 2026 — 10:26:40 PM UTC

## Project Overview

This project uses Ansible to prepare a Linux host and deploy an Nginx web container with Docker. 
The playbook installs the required packages, makes sure Docker is running, creates persistent storage, 
and deploys the container with a defined port and restart policy.

The goal was to make the deployment repeatable so another administrator can run the playbook and get the same result without manually 
setting up each part.

## Repository Tree
.
├── files
├── final-evidence-report.md
├── inventory.ini
├── README.md
├── reports
│   ├── curl-verification.txt
│   ├── docker-ps.txt
│   ├── final_first_run.txt
│   ├── final_second_run.txt
│   ├── final-web-inspect.json
│   └── final-web-logs.txt
└── site.yml

## Production Standards Checklist

- Comments and clear task names: The playbook includes comments explaining the purpose of the automation and descriptive task names.
- Least-privilege permissions: Project and report files were set to `644`. 
The owner can edit them, while group and other users have read-only access.
- Saved logs and command output: Ansible runs, Docker inspection, container logs, 
and curl verification were saved in the `reports/` directory.
- Troubleshooting preserves logs: The README documents collecting container logs and inspection details before 
stopping or removing a container.
- Network and port state: The deployment uses host port `8081` and container port `80`. 
This avoids the existing Week 14 service using port `8080`.
- Hostname and timestamp: This report records the hostname and timestamp in its header.

## Ansible Evidence

- Inventory successfully identified `cvnp1606lab` as a local web host.
- Ansible ping test returned `pong`.
- Playbook syntax check passed.
- First deployment completed with `ok=5 changed=3 failed=0`.
- Second deployment completed with `ok=5 changed=0 failed=0`, confirming idempotency.
- Check mode completed before the actual deployment.

## Docker Evidence

- Container name: `final-web`
- Image: `nginx:1.25-alpine`
- Host port: `8081`
- Container port: `80`
- Volume: `final-web-data`
- Restart policy: `unless-stopped`
- Container status: Running
- Docker logs and inspection details saved in `reports/`.

## Curl Verification

The web service was tested using:

`curl -I http://localhost:8081`

The server returned `HTTP/1.1 200 OK`, confirming that the Nginx container was responding successfully.

## Rollback Notes

Before removing the container, save its logs and inspection details.

To stop and remove the container:

`sudo docker stop final-web`

`sudo docker rm final-web`

The persistent volume `final-web-data` should be kept unless it is confirmed that the stored data is no longer needed.

The Ansible playbook can be run again to redeploy the service.


## Troubleshooting

| Issue | Resolution |
|---|---|
| Ansible connection failed | Check the inventory and connection settings. |
| Playbook syntax error | Run the syntax check and correct the YAML. |
| Docker not running | Start the Docker service. |
| Container not running | Check container status and logs. |
| Port conflict | Check which service is using the port. |
| Web page not responding | Check the container, port mapping, and Nginx logs. |

## Final Reflection

This project created a repeatable Docker deployment using Ansible. 
Another administrator can review the README, run the playbook, and use the saved reports to verify the deployment. 
The second playbook run made no changes, confirming that the setup is repeatable.
