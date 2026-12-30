#!/bin/sh
# Build blood-gallery with the bloodc compiler.
set -e
if command -v bloodc >/dev/null 2>&1; then
    bloodc src/main.blood -o blood-gallery
elif [ -d ../bloodc ]; then
    PYTHONPATH=../bloodc python3 -m bloodc src/main.blood -o blood-gallery
else
    echo "bloodc not found. Install it with:"
    echo "  pip install git+https://github.com/K-z89/bloodc"
    exit 1
fi
echo "built ./blood-gallery"
