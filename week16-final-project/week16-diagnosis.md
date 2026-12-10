Week 16 Break/Fix Diagnosis

1. State

The curl command failed because nothing was listening on port 8080. The empty docker ps output showed no running containers. 
The empty docker ps -a output before starting Docker showed that the Docker daemon was not available to list containers. 
systemctl is-active docker returned inactive, confirming Docker was stopped.

After Docker was started, docker ps -a showed final-web with exit code 0. This indicates the container exited cleanly rather than crashing. 
Finally, systemctl is-enabled docker returned disabled, showing Docker was not configured to start automatically at boot.

2. Root Cause

The most likely cause was that Docker was disabled at startup. The container's restart policy could be correct, 
but it cannot restart a container when the Docker service itself is not running. 
The problem is the host service configuration, not necessarily the container or Ansible playbook.

3. Remediation

The first step is to enable Docker at boot and start it:

sudo systemctl enable --now docker

If the container does not start, check its status and preserve its logs and inspection details before taking further action:

sudo docker ps -a

sudo docker logs final-web

sudo docker inspect final-web

Then start the existing container:

sudo docker start final-web

4. Verification

First, verify Docker is enabled and running:

systemctl is-enabled docker

systemctl is-active docker

Second, verify the container is running and the web service responds:

sudo docker ps

curl -I http://localhost:8080

Finally, reboot the host and repeat these checks after reconnecting. Docker should start automatically, 
the container should return to a running state, and curl should return HTTP 200. 
This confirms the fix survives a reboot rather than only working until the next shutdown.
