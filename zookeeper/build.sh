#!/bin/bash

# This script builds and pushes the zookeeper images for amd64 and arm64,
# and then creates and pushes a manifest list.

# Exit on any error
set -e

# Image details
REGISTRY="registry.cn-zhangjiakou.aliyuncs.com/oinone"
# REGISTRY="harbor.oinone.top/pamirs-oinone-base"
IMAGE_NAME="zookeeper"
TAG="3.5.8"

# Image names for each architecture
IMAGE_AMD64="$REGISTRY/$IMAGE_NAME:$TAG-amd64"
IMAGE_ARM64="$REGISTRY/$IMAGE_NAME:$TAG-arm64"
MANIFEST_NAME="$REGISTRY/$IMAGE_NAME:$TAG"

# Build amd64 image
echo "Building amd64 image: $IMAGE_AMD64"
docker build --platform linux/amd64 -f Dockerfile-amd64 -t "$IMAGE_AMD64" .

# Build arm64 image
echo "Building arm64 image: $IMAGE_ARM64"
docker build --platform linux/arm64 -f Dockerfile-arm64 -t "$IMAGE_ARM64" .

# Push the architecture-specific images
echo "Pushing amd64 image: $IMAGE_AMD64"
docker push "$IMAGE_AMD64"
echo "Pushing arm64 image: $IMAGE_ARM64"
docker push "$IMAGE_ARM64"

# Create the manifest list
echo "Creating manifest list: $MANIFEST_NAME"
docker manifest rm "$MANIFEST_NAME" || echo 'ignored error'
docker manifest create "$MANIFEST_NAME" \
  --amend "$IMAGE_AMD64" \
  --amend "$IMAGE_ARM64"

# Annotate the manifest list
docker manifest annotate "$MANIFEST_NAME" "$IMAGE_AMD64" --os linux --arch amd64
docker manifest annotate "$MANIFEST_NAME" "$IMAGE_ARM64" --os linux --arch arm64

# Push the manifest list
echo "Pushing manifest list: $MANIFEST_NAME"
docker manifest push "$MANIFEST_NAME"

echo "Done."
