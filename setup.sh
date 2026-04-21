#!/bin/bash
set -e

echo "==> Checking FVM..."
if ! command -v fvm &>/dev/null; then
    echo "FVM not found. Installing via dart pub global..."
    dart pub global activate fvm
fi

echo "==> Installing latest stable Flutter via FVM..."
fvm install stable
fvm use stable --force

echo "==> Fetching latest openapi-generator-cli version from Maven Central..."
LATEST=$(curl -s https://repo1.maven.org/maven2/org/openapitools/openapi-generator-cli/maven-metadata.xml \
    | grep -o '<latest>[^<]*' | sed 's/<latest>//')

if [ -z "$LATEST" ]; then
    echo "ERROR: Could not determine latest openapi-generator-cli version. Check your internet connection."
    exit 1
fi

echo "==> Downloading openapi-generator-cli ${LATEST}..."
curl -L \
  "https://repo1.maven.org/maven2/org/openapitools/openapi-generator-cli/${LATEST}/openapi-generator-cli-${LATEST}.jar" \
  -o openapi-generator-cli.jar

echo ""
echo "Setup complete!"
echo "  Flutter: $(fvm flutter --version 2>/dev/null | head -1)"
echo "  OpenAPI Generator JAR: ${LATEST}"
echo ""
echo "Next steps:"
echo "  1. Add your OpenAPI .yaml spec file to this directory"
echo "  2. Edit openapi-config.yaml: set inputSpec and pubName"
echo "  3. Edit pubspec.yaml: set name"
echo "  4. Run: ./build_models.sh"
