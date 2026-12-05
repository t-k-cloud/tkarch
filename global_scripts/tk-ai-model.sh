#!/bin/bash

SCRIPT_DIR=$(dirname "$(realpath "${BASH_SOURCE[0]}")")

case "${1:-}" in
  qwen3-27b|qwen4-35b) MODEL=$1; shift ;;
  *) printf 'Usage: %s {qwen3-27b|qwen4-35b} [compose command...]\n' "${0##*/}" >&2; exit 2 ;;
esac

if [ "$#" -eq 0 ]; then
  set -- up
fi
exec docker compose -f "$SCRIPT_DIR/$MODEL.yml" "$@"
