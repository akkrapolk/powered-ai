#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "${SCRIPT_DIR}/../.." && pwd)"
KNOWLEDGE_DIR="${ROOT_DIR}/knowledge"
TARGET_FILE="${ROOT_DIR}/GEMINI.md"

START_MARKER="<!-- AUTO-GENERATED KNOWLEDGE START -->"
END_MARKER="<!-- AUTO-GENERATED KNOWLEDGE END -->"

if [[ ! -d "${KNOWLEDGE_DIR}" ]]; then
  echo "Error: missing knowledge directory: ${KNOWLEDGE_DIR}" >&2
  exit 1
fi

tmp_verify="$(mktemp)"
tmp_unverify="$(mktemp)"

if [[ -d "${KNOWLEDGE_DIR}/verify" ]]; then
  find "${KNOWLEDGE_DIR}/verify" -type f -name '*.md' | sort > "${tmp_verify}"
fi
if [[ -d "${KNOWLEDGE_DIR}/unverify" ]]; then
  find "${KNOWLEDGE_DIR}/unverify" -type f -name '*.md' | sort > "${tmp_unverify}"
fi

tmp_block="$(mktemp)"
{
  echo "${START_MARKER}"
  if [[ ! -s "${tmp_verify}" && ! -s "${tmp_unverify}" ]]; then
    echo "<!-- No knowledge markdown files found -->"
  else
    if [[ -s "${tmp_verify}" ]]; then
      echo "<!-- verify -->"
      while IFS= read -r file; do
        relative_path="${file#${ROOT_DIR}/}"
        echo "@${relative_path}"
      done < "${tmp_verify}"
    fi
    if [[ -s "${tmp_unverify}" ]]; then
      [[ -s "${tmp_verify}" ]] && echo
      echo "<!-- unverify -->"
      while IFS= read -r file; do
        relative_path="${file#${ROOT_DIR}/}"
        echo "@${relative_path}"
      done < "${tmp_unverify}"
    fi
  fi
  echo "${END_MARKER}"
} > "${tmp_block}"

if [[ ! -f "${TARGET_FILE}" ]]; then
  {
    echo "# Project"
    echo
    cat "${tmp_block}"
  } > "${TARGET_FILE}"
  rm -f "${tmp_block}"
  echo "Created ${TARGET_FILE}"
  exit 0
fi

if grep -Fxq "${START_MARKER}" "${TARGET_FILE}" && grep -Fxq "${END_MARKER}" "${TARGET_FILE}"; then
  tmp_out="$(mktemp)"
  awk -v start="${START_MARKER}" -v end="${END_MARKER}" -v block_file="${tmp_block}" '
    BEGIN {
      while ((getline line < block_file) > 0) {
        block = block line ORS
      }
      close(block_file)
      in_block = 0
    }
    $0 == start {
      printf "%s", block
      in_block = 1
      next
    }
    $0 == end {
      in_block = 0
      next
    }
    !in_block { print }
  ' "${TARGET_FILE}" > "${tmp_out}"
  mv "${tmp_out}" "${TARGET_FILE}"
else
  {
    echo
    cat "${tmp_block}"
  } >> "${TARGET_FILE}"
fi

rm -f "${tmp_block}"
rm -f "${tmp_verify}" "${tmp_unverify}"
echo "Updated ${TARGET_FILE}"