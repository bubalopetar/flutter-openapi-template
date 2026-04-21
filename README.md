# Flutter OpenAPI Template

A reusable template for generating Dart/Flutter API client packages from an OpenAPI 3.0 spec using [openapi-generator](https://openapi-generator.tech/) and [FVM](https://fvm.app/).

## Prerequisites

- [Java](https://adoptium.net/) (JRE 11+) — required to run the OpenAPI generator
- [Dart SDK](https://dart.dev/get-dart) — required to install FVM
- Internet access — `setup.sh` downloads Flutter (via FVM) and the latest generator JAR

## Quick Start

### 1. Clone or use this template

```bash
git clone <repo-url> my_api_client
cd my_api_client
```

### 2. Run setup

Downloads the latest stable Flutter via FVM and the latest `openapi-generator-cli.jar` from Maven Central:

```bash
chmod +x setup.sh build_models.sh
./setup.sh
```

### 3. Add your OpenAPI spec

Copy your `.yaml` swagger file into the project root. You can use `example-api.yaml` as a reference.

### 4. Configure the generator

Edit `openapi-config.yaml`:

```yaml
inputSpec: ./your-api-spec.yaml  # your .yaml file name
additionalProperties:
  pubName: your_package_name     # your Dart package name
```

Edit `pubspec.yaml`:

```yaml
name: your_package_name  # same as pubName above
```

### 5. Generate the client

```bash
./build_models.sh
```

This runs the OpenAPI generator and then `build_runner` to produce the `.g.dart` serialization files.

## Re-generating after spec changes

Just run `./build_models.sh` again. All files under `lib/`, `test/`, and `doc/` are regenerated on each run.

## Using the generated package

**As a local dependency** in another Flutter project's `pubspec.yaml`:

```yaml
dependencies:
  your_package_name:
    path: ../my_api_client
```

**As a git dependency:**

```yaml
dependencies:
  your_package_name:
    git:
      url: https://github.com/your-org/my_api_client
```

## Project structure

```
.
├── your-api-spec.yaml       # Your OpenAPI spec (add this)
├── openapi-config.yaml      # Generator configuration
├── pubspec.yaml             # Dart package manifest
├── build.yaml               # json_serializable options
├── analysis_options.yaml    # Strict Dart analyzer settings
├── setup.sh                 # One-time setup: FVM + JAR download
├── build_models.sh          # Re-run to regenerate after spec changes
└── example-api.yaml         # Minimal spec for reference/testing
```

## GitHub Template Setup

To use this repo as a GitHub template:

1. Push it to GitHub
2. Go to **Settings** → check **"Template repository"**
3. Click **"Use this template"** on future projects
