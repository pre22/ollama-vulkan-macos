#!/usr/bin/env bash
# Build this checkout and install it over Ollama.app. No GitHub release needed.
# Usage: bash vulkan-macos/build-install.sh
set -euo pipefail
cd "$(dirname "$0")/.."
brew install go cmake molten-vk vulkan-loader vulkan-headers glslang shaderc
export VULKAN_SDK="$(brew --prefix)"
rm -rf build
cmake -B build -DOLLAMA_LLAMA_BACKENDS=vulkan
cmake --build build --parallel 8
go build .
bash vulkan-macos/package.sh build dist/ollama-vulkan-macos
LOCAL_PAYLOAD="$PWD/dist/ollama-vulkan-macos" bash vulkan-macos/install.sh
