#!/bin/sh
#
# This script reads a file and substitutes environment variables using only POSIX shell features.
# It replaces placeholders like ${VAR} or $VAR with the values of the corresponding environment variables.
# This is the most portable alternative, intended for minimal environments where `envsubst` and `perl` are not available.
#
# Usage: ./envsubst.sh <template_file> > <output_file>

set -e

# Expects one argument: the template file
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <template_file>" >&2
    exit 1
fi

TEMPLATE_FILE=$1

if [ ! -f "$TEMPLATE_FILE" ]; then
    echo "Error: Template file not found: $TEMPLATE_FILE" >&2
    exit 1
fi

# Read the entire template file into a variable.
TEMPLATE_CONTENT=$(cat "$TEMPLATE_FILE")

# Use eval with a "here document" to perform the substitution.
# This causes the shell to expand the variables inside the TEMPLATE_CONTENT.
# Note: This approach is very powerful but can be a security risk if the template
# file contains malicious command substitutions like `$(reboot)`.
# Only use this with trusted template files.
eval "cat <<EOF
$TEMPLATE_CONTENT
EOF"
