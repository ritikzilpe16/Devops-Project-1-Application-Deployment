#!/bin/bash
set -e

IMAGE_NAME=$1
TAG=$2
CONTAINER_NAME=react-app

docker stop $CONTAINER_NAME || true
docker rm $CONTAINER_NAME || true

docker run -d \
  --name $CONTAINER_NAME \
  -p 80:80 \
  $IMAGE_NAME:$TAG
