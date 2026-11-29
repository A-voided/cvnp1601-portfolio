Week 14 Tech Lead Note

This week I worked with Docker to deploy and manage an Nginx container. I installed Docker, pulled a pinned image, created a named volume, 
and configured the container to restart unless it was manually stopped.

I verified that the website was reachable through port 8080 and used Docker logs and inspect commands to check the container configuration. 
I also restarted the container and confirmed that the website still responded afterward.

One thing I learned was that having a port mapped does not always mean a service is reachable. If an application only listens on 127.0.0.1 
inside its container, outside connections will still fail. It needs to listen on 0.0.0.0 for Docker port publishing to work.
