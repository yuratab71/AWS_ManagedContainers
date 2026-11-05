#!/bin/bash

set -euo pipefail

DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" &>/dev/null && pwd -P)

cd $DIR/..

export AWS_ACCESS_KEY_ID="dummy"
export AWS_SECRET_ACCESS_KEY="dummy"

# workaround for testcontainers bug
# https://github.com/testcontainers/testcontainers-java/issues/11212
echo api.version=1.44 >>"$HOME/.docker.java.properties"

./mvnw -B test
