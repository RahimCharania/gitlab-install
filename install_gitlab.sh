#!/bin/bash

# GitLab Automated Installer for Ubuntu 24.04
# Usage: sudo ./install_gitlab.sh
  
  set -e

 # 1. Get the primary IP address
IP_ADDR=$(hostname -I | awk '{print $1}')
 
 echo "Starting GitLab installation on IP: $IP_ADDR"
 
   # 2. Update and install dependencies
 export DEBIAN_FRONTEND=noninteractive
   apt-get update -y
 apt-get install -y curl openssh-server ca-certificates tzdata perl postfix

# 3. Add GitLab Repository
curl -sS https://packages.gitlab.com/install/repositories/gitlab/gitlab-ce/script.deb.sh | bash

# 4. Install GitLab with External URL configured
EXTERNAL_URL="http://$IP_ADDR" apt-get install -y gitlab-ce

 # 5. Extract initial root password
ROOT_PASSWORD=$(cat /etc/gitlab/initial_root_password | grep "Password:" | awk '{print $2}')

# 6. Output Login Details
echo "----------------------------------------------------"
echo "GitLab Installation Complete!"
echo "URL:      http://$IP_ADDR"
echo "Username: root"
echo "Password: $ROOT_PASSWORD"
echo "----------------------------------------------------"
echo "Note: Change your password immediately after login."
echo "The password file /etc/gitlab/initial_root_password will be deleted in 24h."
