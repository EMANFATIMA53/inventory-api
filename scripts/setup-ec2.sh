#!/usr/bin/env bash
# Prepares an Ubuntu 24.04 EC2 instance: swap, Docker, Node.js 24, Java 21, Jenkins, Ansible.
# Run on the instance:  bash setup-ec2.sh
set -euo pipefail

# [SWAP] Stops a 2 GB instance from running out of memory during builds.
if [ ! -f /swapfile ]; then
  sudo fallocate -l 2G /swapfile
  sudo chmod 600 /swapfile
  sudo mkswap /swapfile
  sudo swapon /swapfile
  echo '/swapfile none swap sw 0 0' | sudo tee -a /etc/fstab
fi

# [BASE PACKAGES] Docker, Java 21 (needed by Jenkins), Git and Ansible.
sudo apt-get update
sudo apt-get install -y ca-certificates curl wget git fontconfig openjdk-21-jre docker.io docker-buildx ansible
sudo systemctl enable --now docker

# [NODE.JS] Used by the Jenkins install and test stages.
curl -fsSL https://deb.nodesource.com/setup_24.x -o /tmp/nodesource_setup.sh
sudo bash /tmp/nodesource_setup.sh
sudo apt-get install -y nodejs

# [JENKINS]
sudo install -m 0755 -d /etc/apt/keyrings
sudo wget -O /etc/apt/keyrings/jenkins-keyring.asc https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/" \
  | sudo tee /etc/apt/sources.list.d/jenkins.list > /dev/null
sudo apt-get update
sudo apt-get install -y jenkins

# [DOCKER PERMISSIONS] Lets the ubuntu and jenkins users run Docker.
sudo usermod -aG docker ubuntu
sudo usermod -aG docker jenkins
sudo systemctl enable jenkins
sudo systemctl restart jenkins

echo
docker --version
node --version
java -version
ansible --version | head -n 1
systemctl is-active docker jenkins
echo "Setup complete. Log out and back in before using docker as the ubuntu user."
