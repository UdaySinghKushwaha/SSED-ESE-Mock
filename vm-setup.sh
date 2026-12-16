#!/bin/bash
set -eu
sudo install -m 600 /dev/null /etc/docker/daemon.json
echo '{"insecure-registries":["10.97.0.1:5000"]}' | sudo tee /etc/docker/daemon.json >/dev/null
sudo systemctl restart docker
sudo ufw allow OpenSSH
sudo ufw allow 80/tcp
sudo ufw --force enable
sudo docker pull 10.97.0.1:5000/ssed-frontend:1.0.0
sudo docker pull 10.97.0.1:5000/ssed-backend:1.0.0
sudo docker pull postgres:16-alpine
sudo docker pull redis:7-alpine
sudo docker network create ssed-vm-net
sudo docker run -d --name postgres --network ssed-vm-net --env-file /home/ubuntu/taskflow.env -v /home/ubuntu/init.sql:/docker-entrypoint-initdb.d/init.sql:ro postgres:16-alpine
sudo docker run -d --name redis --network ssed-vm-net redis:7-alpine
sudo docker run -d --name backend --network ssed-vm-net --env-file /home/ubuntu/taskflow.env 10.97.0.1:5000/ssed-backend:1.0.0
sudo docker run -d --name frontend --network ssed-vm-net -p 80:80 10.97.0.1:5000/ssed-frontend:1.0.0
