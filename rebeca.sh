#!/usr/bin/env bash
set -euo pipefail

IMAGE_NAME="rebecapy"
CONTAINER_WORK="/work"

usage() {
    cat <<EOF
Usage: $(basename "$0") [options] [file.rebeca]

Run a Rebeca program using Docker.
If no file is given, runs the default helloworld sample.

Options:
  -b, --build    Rebuild the Docker image before running
  -h, --help     Show this help message

Examples:
  $(basename "$0")                                          # run helloworld
  $(basename "$0") myfile.rebeca
  $(basename "$0") --build samples/basics/helloworld.rebeca
EOF
    exit 0
}

build_image() {
    echo "Building $IMAGE_NAME image..."
    docker build -q -t "$IMAGE_NAME" "$(dirname "$0")" > /dev/null
    echo "Done."
}

# Ensure image exists, build if missing
ensure_image() {
    if ! docker image inspect "$IMAGE_NAME" > /dev/null 2>&1; then
        echo "Image '$IMAGE_NAME' not found."
        build_image
    fi
}

BUILD=false

while [[ $# -gt 0 ]]; do
    case "$1" in
        -h|--help) usage ;;
        -b|--build) BUILD=true; shift ;;
        -*) echo "Unknown option: $1" >&2; usage ;;
        *) break ;;
    esac
done

if [[ "$BUILD" == true ]]; then
    build_image
else
    ensure_image
fi

# No file given — run default helloworld
if [[ $# -eq 0 ]]; then
    docker run --rm "$IMAGE_NAME"
    exit 0
fi

INPUT_FILE="$1"
shift

# Resolve to absolute path
if [[ ! "$INPUT_FILE" = /* ]]; then
    INPUT_FILE="$(pwd)/$INPUT_FILE"
fi

if [[ ! -f "$INPUT_FILE" ]]; then
    echo "Error: file not found: $INPUT_FILE" >&2
    exit 1
fi

FILE_DIR="$(dirname "$INPUT_FILE")"
FILE_NAME="$(basename "$INPUT_FILE")"

docker run --rm -v "$FILE_DIR:$CONTAINER_WORK:ro" "$IMAGE_NAME" "$CONTAINER_WORK/$FILE_NAME" "$@"
