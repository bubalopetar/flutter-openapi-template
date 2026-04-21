#!/bin/bash
set -e

if [ ! -f "openapi-generator-cli.jar" ]; then
    echo "ERROR: openapi-generator-cli.jar not found. Run ./setup.sh first."
    exit 1
fi

java -jar openapi-generator-cli.jar generate -c openapi-config.yaml
fvm flutter pub get
fvm flutter pub run build_runner build --delete-conflicting-outputs
