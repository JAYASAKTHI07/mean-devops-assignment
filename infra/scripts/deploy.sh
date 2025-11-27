#!/bin/bash
set -e

# location of repo infra/docker-compose
REPO_DIR=~/crud-dd-mean-devops/infra
cd $REPO_DIR

# ensure latest compose file present
git pull origin main

# pull latest images
docker compose pull

# recreate
docker compose up -d --remove-orphans --build

