Week 14 Container Handoff Runbook

Container information

Container name: helpdesk-web
Image: nginx:1.25-alpine
Host port: 8080
Container port: 80
Volume: helpdesk-data
Restart policy: unless-stopped

Website address

http://localhost:8080

Expected running container

sudo docker ps --filter name=helpdesk-web

The container should show as Up with port 8080 mapped to port 80.

Useful commands

View container logs

sudo docker logs --tail 50 helpdesk-web

Inspect container settings

sudo docker inspect helpdesk-web

Check volume

sudo docker volume inspect helpdesk-data

Stop container

sudo docker stop helpdesk-web

Start container

sudo docker start helpdesk-web

Troubleshooting

Image pull denied
Check the image name and tag. Make sure Docker can reach the image registry.

Port already allocated
Check whether another process is using port 8080 with ss -tlnp. Stop the conflicting service or choose another host port.

Container exits immediately
Check docker logs helpdesk-web for startup errors and inspect the container state.

Curl connection refused
Check that the container is running and that port 8080 is mapped to port 80. Check the Nginx logs.

Website responds with the wrong content
Check the mounted volume and the files stored in the Nginx web directory.

Data missing after container recreation
Check whether the named volume helpdesk-data was reused. Data stored only inside the container can be lost when the container is removed.

Restart behavior

The container uses the unless-stopped restart policy. Docker will attempt to restart it after a Docker service restart unless it was manually stopped.

Volume decision

The named volume helpdesk-data is mounted read/write at /usr/share/nginx/html. It remains available after a container restart. File persistence after container removal and recreation has not yet been tested.

Rollback and cleanup

To stop the container:

sudo docker stop helpdesk-web

To remove the container:

sudo docker rm helpdesk-web

WARNING: Do not remove the helpdesk-data volume unless its contents are no longer needed. Removing the volume can permanently delete stored website data.

To remove the volume only when it is safe:

sudo docker volume rm helpdesk-data
