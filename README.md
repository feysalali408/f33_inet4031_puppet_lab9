# INET 4031 – Puppet Lab 9: Configuration as Code

## Overview
This repository contains my Puppet manifests for automating:
1. User and group creation
2. Home directory management
3. LAMP stack installation (Apache, PHP, MariaDB)
4. Test files such as phpinfo.php

## Files
- `lamp_stack_server.pp` — Full LAMP stack configuration
- `users.pp` — Creates required users and groups using Puppet
- `hello.pp` — Creates /tmp/hello.txt for testing

## How to Apply Manifests
Run Puppet locally on Ubuntu:

sudo puppet apply lamp_stack_server.pp
sudo puppet apply users.pp
sudo puppet apply hello.pp

## Verification
- Apache installed and running
- PHP installed and phpinfo.php loads successfully
- Users (user04–user07) created and verified with `su - username`
- Groups created and verified with `cat /etc/group`

## Author
Feysal Ali
INET 4031 – Configuration as Code Lab
