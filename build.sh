#!/bin/bash

# This script builds all middleware images.

# Exit on any error
set -e

# Get the script's directory
BASE_DIR=$(dirname "$0")

# Build zookeeper
echo "Building zookeeper..."
(cd "$BASE_DIR/zookeeper" && bash build.sh)

# Build redis
echo "Building redis..."
(cd "$BASE_DIR/redis" && bash build.sh)

# Build mysql
echo "Building mysql..."
(cd "$BASE_DIR/mysql" && bash build.sh)

# Build rocketmq
echo "Building rocketmq..."
(cd "$BASE_DIR/rocketmq" && bash build.sh)

echo "All middleware images built successfully."
