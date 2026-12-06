#!/usr/bin/env bash
# CVNP1601 Week 15 — Evidence Collection Script (Linux/bash)
# Run from the week's portfolio folder (or pass that folder as $1).
# Saves output to evidence-report.txt in that same folder.
# Commit evidence-report.txt to your GitHub portfolio repo under week15-ansible-setup/.
#
# HOW TO RUN:
#   cd week15-ansible-setup/
#   bash collect-evidence.sh
#   # then commit the generated evidence-report.txt and push
#
# GOTCHA: with no $1 argument, WEEK_DIR defaults to the script's own directory.
# Keep this script inside week15-ansible-setup/ and run it from there so it
# scans the right folder for your required files.
#
# Kept intentionally close to plain POSIX shell (array use is the one
# bash-only feature) so it behaves the same on any Linux student VM.

set -uo pipefail
# NOTE: -e is deliberately NOT set. Several checks below (ansible not
# installed on a grading host, no inventory.ini present yet) are expected to
# return non-zero without the whole report aborting — each such call is
# guarded with an explicit if/else so failures are reported inline instead
# of killing the script.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"
# Week folder defaults to this script's own directory, but can be overridden by
# passing a path as the first argument — useful for testing against a scratch folder.
WEEK_DIR="${1:-$SCRIPT_DIR}"
OUT_FILE="$WEEK_DIR/evidence-report.txt"

lines=()
lines+=("=== CVNP1601-W15 Evidence Report ===")
lines+=("Generated : $(date '+%Y-%m-%d %H:%M:%S')")
lines+=("Host      : $(hostname 2>/dev/null || uname -n)")
lines+=("Week      : 15")
lines+=("Folder    : $WEEK_DIR")
lines+=("")

# ── Ansible availability ──────────────────────────────────────────────────────
# Proves the control node has Ansible installed at all before trusting any
# playbook evidence in this folder.
lines+=("[ANSIBLE AVAILABILITY — ansible --version]")
if output=$(ansible --version 2>&1 | head -1); then
    lines+=("  $output")
else
    lines+=("  ansible --version failed (Ansible may not be installed on this host): $output")
fi
lines+=("")

# ── Inventory scope ────────────────────────────────────────────────────────────
# Proves Task 1: the student's own inventory.ini parses and shows a scoped
# [web] group, run against whatever inventory file they actually committed.
lines+=("[INVENTORY SCOPE — ansible-inventory --list]")
if [ -f "$WEEK_DIR/inventory.ini" ]; then
    if output=$(ansible-inventory -i "$WEEK_DIR/inventory.ini" --list 2>&1); then
        lines+=("  inventory.ini parsed successfully (see committed file for full group detail)")
    else
        lines+=("  ansible-inventory failed against the committed inventory.ini: $output")
    fi
else
    lines+=("  inventory.ini not found in $WEEK_DIR — cannot confirm scope.")
fi
lines+=("")

# ── Playbook syntax ────────────────────────────────────────────────────────────
# Proves Task 2: the committed site.yml is at least structurally valid,
# independent of whatever the student's own screenshot shows.
lines+=("[PLAYBOOK SYNTAX — ansible-playbook --syntax-check]")
if [ -f "$WEEK_DIR/site.yml" ] && [ -f "$WEEK_DIR/inventory.ini" ]; then
    if output=$(ansible-playbook -i "$WEEK_DIR/inventory.ini" "$WEEK_DIR/site.yml" --syntax-check 2>&1); then
        lines+=("  syntax-check passed")
    else
        lines+=("  syntax-check failed: $output")
    fi
else
    lines+=("  site.yml or inventory.ini not found in $WEEK_DIR — cannot run syntax-check.")
fi
lines+=("")

# ── Required files ────────────────────────────────────────────────────────────
# Every deliverable the Week 15 assignment requires. Keep this array in sync
# with the assignment's Submission Checklist.
lines+=("[REQUIRED FILES]")
REQUIRED_FILES=(
    "README.md"
    "inventory.ini"
    "site.yml"
    "reports/first_run.txt"
    "reports/second_run.txt"
    "tech-lead-note.md"
    "troubleshooting-narrative.md"
    "week15-diagnosis.md"
)
for f in "${REQUIRED_FILES[@]}"; do
    p="$WEEK_DIR/$f"
    if [ -f "$p" ]; then
        size=$(wc -c <"$p" 2>/dev/null | tr -d ' ')
        lines+=("  $f : FOUND ($size bytes)")
    else
        lines+=("  $f : NOT FOUND")
    fi
done
lines+=("")

# ── Secret / credential leak scan ─────────────────────────────────────────────
# Best-effort warning pass over every file about to be committed. Not a
# substitute for reviewing your own submission — it catches the common,
# careless leaks (pasted tokens, private keys, literal passwords, and — for
# this week specifically — a plaintext become/vault password left in a file).
lines+=("[SECRET SCAN]")
SECRET_PATTERNS=(
    'BEGIN (RSA|OPENSSH|DSA|EC|PGP) PRIVATE KEY'  # private key material
    'AKIA[0-9A-Z]{16}'                            # AWS access key id
    'aws_secret_access_key'                       # AWS secret key
    'ghp_[0-9A-Za-z]{36}'                         # GitHub personal access token
    'gh[pousr]_[0-9A-Za-z]{20,}'                  # other GitHub token prefixes
    'xox[baprs]-[0-9A-Za-z-]+'                    # Slack token
    'ansible_become_pass'                         # plaintext become password variable
    'ansible_ssh_pass'                            # plaintext SSH password variable
    'password[[:space:]]*[:=][[:space:]]*[^[:space:]]+'
    'passwd[[:space:]]*[:=][[:space:]]*[^[:space:]]+'
    'secret[[:space:]]*[:=][[:space:]]*[^[:space:]]+'
    'api[_-]?key[[:space:]]*[:=][[:space:]]*[^[:space:]]+'
    'token[[:space:]]*[:=][[:space:]]*[^[:space:]]+'
)
secrets_found=0
# Process substitution (not a pipe) so this loop runs in the current shell —
# lines+=(...) and secrets_found below need to persist after the loop ends.
while IFS= read -r f; do
    base="$(basename "$f")"
    case "$base" in
        evidence-report.txt) continue ;;
    esac
    # Skip binaries/non-text files (screenshots, etc.) — grep -I self-detects.
    if ! grep -Iq . "$f" 2>/dev/null; then
        continue
    fi
    for pat in "${SECRET_PATTERNS[@]}"; do
        if grep -EIiq "$pat" "$f" 2>/dev/null; then
            lines+=("  WARNING: possible secret/token pattern found in ${f#"$WEEK_DIR"/} — review before committing (pattern: $pat)")
            secrets_found=1
        fi
    done
done < <(find "$WEEK_DIR" -type f \( -name "*.txt" -o -name "*.md" -o -name "*.ini" -o -name "*.yml" -o -name "*.yaml" \) 2>/dev/null)
if [ "$secrets_found" -eq 0 ]; then
    lines+=("  No obvious secret/token patterns detected. Still manually review every file before committing.")
fi
lines+=("")

lines+=("Commit this file (evidence-report.txt) to your GitHub repo under week15-ansible-setup/.")
lines+=("Screenshots of inventory, ping, and recap evidence are not checked above (binary/non-deterministic")
lines+=("filenames) but are still required per the Submission Checklist.")

printf '%s\n' "${lines[@]}" >"$OUT_FILE"
printf '%s\n' "${lines[@]}"
