Tech Lead Deployment Note

The Week 16 project uses Ansible to prepare a Linux host and deploy an Nginx web container through Docker. 
The playbook installs Docker and the Python Docker SDK, 
ensures the Docker service is enabled and running, creates persistent storage, and deploys the container.

The container is named final-web and uses the nginx:1.25-alpine image. It listens on host port 8081, mapped to container port 80. 
Its persistent volume is named final-web-data, and its restart policy is set to unless-stopped.

The deployment was tested with Ansible syntax checking, check mode, and two actual playbook runs. The first run made the required 
changes. The second run reported changed=0, confirming that the playbook was idempotent. 
Docker inspection and logs were saved, and a curl request to http://localhost:8081 returned HTTP 200.

If the service stops responding, check the Docker service and container status first. 
Review the container logs and inspection details before restarting or removing anything. 
The persistent volume should not be deleted during routine troubleshooting because it may contain important data.

Another administrator can review the README and saved reports, then rerun the Ansible playbook to deploy or restore the service.
