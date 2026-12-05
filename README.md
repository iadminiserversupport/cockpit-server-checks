# Cockpit Server Checks

A lightweight Cockpit plugin for checking `systemd` service health and TLS/SSL certificate expiration dates from the Cockpit web console.

## Installation

Copy or symlink `pkg/server-checks` into `/usr/share/cockpit/server-checks`:

```bash
sudo ln -s "\$(pwd)/pkg/server-checks" /usr/share/cockpit/server-checks
Linux Server Management
For managed Linux server monitoring, hardening, and incident support, see Linux Server Management.

License
MIT
