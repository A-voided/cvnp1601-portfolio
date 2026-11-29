Week 14 Troubleshooting Narrative

What went wrong or could have gone wrong?

The main issue in the break/fix scenario was that the application was listening on 127.0.0.1 inside the container instead of 0.0.0.0. 
This prevented outside connections from reaching it even though Docker had port 8080 mapped correctly. 
Other possible problems included a port conflict, a container failing to start, or a missing volume.

What evidence did you check first?

I checked the Docker version, running containers, available images, and whether port 8080 was already in use. 
I also checked the container status, logs, and inspection details to see how the container was configured.

What did you try?

I installed Docker, pulled the Nginx image, created a named volume, and deployed the container with port 8080 mapped to port 80. 
I used curl to test the website and checked the logs and container settings to confirm everything was working.

What fixed it or what would you try next?

The Nginx container worked with the correct port mapping and volume settings. For the separate reportgen-web problem, 
I would change the application configuration so it listens on 0.0.0.0:80 instead of 127.0.0.1:80, then restart or recreate the container.

How did you verify the result?

I used docker ps to confirm the container was running and checked the port mapping. I also used docker logs, docker inspect, and curl. 
After restarting the container, curl returned HTTP 200 OK again.

What was the security impact?

A container that is not configured correctly can cause service downtime. Publishing a port can also expose a service to other systems on the network,
so access should be limited to what is needed. The named volume is writable
so its contents should be protected and should not be deleted during cleanup if the data is needed.
