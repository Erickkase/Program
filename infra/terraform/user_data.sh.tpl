#!/bin/bash
set -e

# Install docker
dnf update -y
dnf install -y docker
systemctl enable docker
systemctl start docker

# Run backend container
docker pull ${dockerhub_user}/${backend_image}
docker rm -f backend || true
docker run -d --name backend \
  -e DATABASE_URL='${database_url}' \
  -p 8000:8000 \
  ${dockerhub_user}/${backend_image}

# Run frontend (nginx proxy /api -> backend:8000)
docker pull ${dockerhub_user}/${frontend_image}
docker rm -f frontend || true
docker run -d --name frontend \
  --link backend:backend \
  -p 80:80 \
  ${dockerhub_user}/${frontend_image}
