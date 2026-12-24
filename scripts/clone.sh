#!/usr/bin/env bash
# Shallow-clone the sample repos listed in README.md into ./samples/<group>/.
# Usage: ./scripts/clone.sh <group>... | all
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DEST="$ROOT/samples"

apple=(
  apple/coreai-models
  apple/coreai-torch
  apple/coreai-optimization
  apple/foundation-models-utilities
  apple/python-apple-fm-sdk
)
google=(
  google-ai-edge/litert-samples
  google-ai-edge/LiteRT-LM
  google-ai-edge/gallery
  google-ai-edge/ml-drift
  android/ai-samples
  googlesamples/mlkit
  google/adk-kotlin
)
community=(
  Shubhamsaboo/awesome-llm-apps
  rudrankriyam/Foundation-Models-Framework-Lab
  huggingface/AnyLanguageModel
  IvanCampos/Foundation-Models-Playgrounds
  fikrikarim/parlor
  dineshsoudagar/local-llms-on-android
  john-rocky/apple-silicon-llm-bench
  argmaxinc/argmax-oss-swift
  ml-explore/mlx-swift-examples
)
GROUPS_ALL=(apple google community)

usage() {
  echo "Usage: $0 <group>... | all"
  for g in "${GROUPS_ALL[@]}"; do
    eval "repos=(\"\${${g}[@]}\")"
    echo "  $g: ${repos[*]}"
  done
  exit 1
}

clone_group() {
  local g="$1" repo dir
  eval "repos=(\"\${${g}[@]}\")"
  mkdir -p "$DEST/$g"
  for repo in "${repos[@]}"; do
    dir="$DEST/$g/${repo#*/}"
    if [[ -d "$dir/.git" ]]; then
      echo "Pull  $repo"
      git -C "$dir" pull --ff-only --quiet || echo "  (pull failed for $repo, skipped)"
    else
      echo "Clone $repo"
      git clone --depth 1 --quiet "https://github.com/$repo.git" "$dir" || echo "  (clone failed for $repo, skipped)"
    fi
  done
}

[[ $# -eq 0 ]] && usage
[[ "$1" == "all" ]] && set -- "${GROUPS_ALL[@]}"
for g in "$@"; do
  case " ${GROUPS_ALL[*]} " in
    *" $g "*) clone_group "$g" ;;
    *) echo "Unknown group: $g"; usage ;;
  esac
done
