#!/bin/bash

SCRIPT_DIR=$(dirname "$(realpath "${BASH_SOURCE[0]}")")

case "${1:-}" in
  qwen3-27b|qwen4-35b) MODEL=$1; shift ;;
  *) echo "Usage: $0 {qwen3-27b|qwen4-35b} [--model-path PATH] [compose command...]"; exit 2 ;;
esac

if [ "${1:-}" = --model-path ]; then
  MODEL_PATH=$(realpath -m -- "$2") || exit 2
  export MODEL_PATH
  shift 2
fi

if [ "$#" -eq 0 ]; then
  set -- up
fi

exec docker compose -f "$SCRIPT_DIR/$MODEL.yml" "$@"
