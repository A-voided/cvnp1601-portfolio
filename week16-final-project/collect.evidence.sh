#!/usr/bin/env bash
# CVNP1601 Week 16 — Evidence Collection Script (Linux/bash)
# Run from the week's portfolio folder (or pass that folder as $1).
# Saves output to evidence-report.txt in that same folder.
# Commit evidence-report.txt to your GitHub portfolio repo under week16-final-project/.
#
# HOW TO RUN:
#   cd week16-final-project/
#   bash collect-evidence.sh
#   # then commit the generated evidence-report.txt and push
#
# GOTCHA: with no $1 argument, WEEK_DIR defaults to the script's own directory.
# Keep this script inside week16-final-project/ and run it from there so it
# scans the right folder for your required files.
#
# Kept intentionally close to plain POSIX shell (array use is the one
# bash-only feature) so it behaves the same on any Linux student VM.

set -uo pipefail
# NOTE: -e is deliberately NOT set. Several checks below (ansible/docker not
# installed on a grading host, files not present yet) are expected to return
# non-zero without the whole report aborting — each such call is guarded
# with an explicit if/else so failures are reported inline instead of
# killing the script.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"
# Week folder defaults to this script's own directory, but can be overridden by
# passing a path as the first argument — useful for testing against a scratch folder.
WEEK_DIR="${1:-$SCRIPT_DIR}"
OUT_FILE="$WEEK_DIR/evidence-report.txt"

lines=()
lines+=("=== CVNP1601-W16 Evidence Report (FINAL PROJECT) ===")
lines+=("Generated : $(date '+%Y-%m-%d %H:%M:%S')")
lines+=("Host      : $(hostname 2>/dev/null || uname -n)")
lines+=("Week      : 16")
lines+=("Folder    : $WEEK_DIR")
lines+=("")

# ── Ansible availability and inventory scope ──────────────────────────────────
# Proves Task 2: the control node has Ansible, and the student's own
# inventory.ini parses.
lines+=("[ANSIBLE — availability and inventory scope]")
if output=$(ansible --version 2>&1 | head -1); then
    lines+=("  version : $output")
else
    lines+=("  ansible --version failed (Ansible may not be installed on this host): $output")
fi
if [ -f "$WEEK_DIR/inventory.ini" ]; then
    if ansible-inventory -i "$WEEK_DIR/inventory.ini" --list >/dev/null 2>&1; then
        lines+=("  inventory.ini parsed successfully")
    else
        lines+=("  ansible-inventory failed against the committed inventory.ini")
    fi
else
    lines+=("  inventory.ini not found in $WEEK_DIR — cannot confirm scope.")
fi
lines+=("")

# ── Container runtime state ───────────────────────────────────────────────────
# Proves Task 3: Docker/Podman is available and shows the deployed container.
lines+=("[CONTAINER RUNTIME — docker --version / docker ps -a]")
if output=$(docker --version 2>&1); then
    lines+=("  version : $output")
else
    lines+=("  docker --version failed (Docker may not be installed on this host; Podman capstones should note that here): $output")
fi
if output=$(docker ps -a 2>&1); then
    while IFS= read -r l; do lines+=("  $l"); done <<< "$output"
else
    lines+=("  docker ps -a failed: $output")
fi
lines+=("")

# ── Git history ────────────────────────────────────────────────────────────────
# Proves Task 5: the final project has real version-control history, not one
# giant last-minute commit.
lines+=("[GIT HISTORY — git log --oneline]")
if output=$(git -C "$WEEK_DIR" log --oneline 2>&1); then
    count=$(printf '%s\n' "$output" | wc -l | tr -d ' ')
    lines+=("  $count commit(s) found")
else
    lines+=("  git log failed (folder may not be a Git repo, or Git may not be installed): $output")
fi
lines+=("")

# ── Required files ────────────────────────────────────────────────────────────
# Every deliverable the Week 16 final project requires. Keep this array in
# sync with the assignment's Submission Checklist.
lines+=("[REQUIRED FILES]")
REQUIRED_FILES=(
    "README.md"
    "inventory.ini"
    "site.yml"
    "reports/final_first_run.txt"
    "reports/final_second_run.txt"
    "final-evidence-report.md"
    "tech-lead-note.md"
    "troubleshooting-narrative.md"
    "week16-diagnosis.md"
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
# careless leaks (pasted tokens, private keys, literal passwords, and — since
# this project combines Ansible and Docker — a plaintext become/vault
# password or registry credential left in a file).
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

lines+=("Commit this file (evidence-report.txt) to your GitHub repo under week16-final-project/.")
lines+=("Screenshots of Ansible/Docker verification evidence are not checked above (binary/non-deterministic")
lines+=("filenames) but are still required per the Submission Checklist.")

printf '%s\n' "${lines[@]}" >"$OUT_FILE"
printf '%s\n' "${lines[@]}"
