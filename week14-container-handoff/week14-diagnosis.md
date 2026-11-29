Week 14 Break/Fix Diagnosis

State

The reportgen-web container was running, but the website could not be reached from the host. The container had port 8080 mapped to port 80, 
but curl returned a connection refused error.

Root cause

The application was listening on 127.0.0.1:80 inside the container instead of 0.0.0.0:80.

This means the application was only accepting connections from inside its own container. Docker's port mapping could not make the service reachable 
externally.

Remediation

Change the application configuration or startup command so the service listens on 0.0.0.0:80 instead of 127.0.0.1:80.

After changing the configuration, restart or recreate the container using the corrected settings.

Verification

First, check the application logs or listening socket to confirm it is listening on 0.0.0.0:80.

Second, test the website from the Docker host using curl against http://localhost:8080.

A successful HTTP response confirms the service is reachable through the published port.

The problem was caused by the application's listening address, not the Docker port mapping or the host firewall.
