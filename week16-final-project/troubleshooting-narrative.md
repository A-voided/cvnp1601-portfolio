Trouble Shooting Narrative

1. What went wrong or could have gone wrong?

One possible problem was that the Docker service or the web container might not be running after a host reboot, 
even though the Ansible deployment worked correctly before the reboot.

2. What evidence did you check first?

I checked the Ansible run reports, Docker container status, container logs, inspection details, and the curl 
verification to make sure the deployment had worked and the service was responding.

3. What did you try?

I checked the playbook with Ansible's syntax check and check mode, then ran the playbook and verified the container using Docker commands.

4. What fixed it or what would you try next?

The deployment completed successfully, and the second Ansible run made no changes. If the service failed after a reboot, 
I would first check whether Docker was enabled at startup before changing the container or rerunning the entire playbook.

5. How did you verify the result?

I confirmed that the final-web container was running, reviewed its logs and inspection information, and used curl against localhost on 
port 8081. The server returned HTTP 200, and the second Ansible run reported changed=0.

6. What was the security or reliability impact?

Using a repeatable playbook, persistent storage, saved evidence, and a documented rollback process makes the deployment easier to maintain. 
Checking logs before restarting or removing a container also helps preserve troubleshooting information and prevents unnecessary data loss.
