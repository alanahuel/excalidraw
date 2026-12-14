#!/bin/sh
# Compila @excalidraw/excalidraw del fork y lo empaqueta (ver CRUX.md).
set -e
cd "$(dirname "$0")/../packages/excalidraw"
rm -rf dist ./*.tgz
node ../../scripts/buildPackage.js
../../node_modules/.bin/tsc
bun pm pack
ls -lh ./*.tgz
