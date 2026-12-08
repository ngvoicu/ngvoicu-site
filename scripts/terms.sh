#!/usr/bin/env bash
# Check ngvoicu.dev for retired Provimux virtual-models terms (T1-T3), retired
# providers.dev API v1 paths (T4), retired Provimux protocol/header names (T5-T6),
# and deleted doc links (T7), and verify each pattern fires on a self-test fixture.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"

python3 - "$ROOT" <<'PY'
import os
import re
import sys

root = sys.argv[1]

T1 = re.compile(
    r"only-my-names|only_my_names|onlymynames|/provimux/names\b|provimuxNames\b",
    re.I,
)
T2 = re.compile(
    r"\b(?:my|your) names?\b"
    r"|\bnames? you (?:made|chose)\b"
    r"|\bnames? its owner set\b"
    r"|\bnames? of your own\b"
    r"|\bonly (?:my|the) names\b",
    re.I,
)
T3 = re.compile(r"\bpools?\b", re.I)
T4 = re.compile(r"/api/v1/", re.I)
T5 = re.compile(r"X-Provimux-Protocol:\s*[12]\b", re.I)
T6 = re.compile(r"X-Provimux-(?:Account|Entry)\b", re.I)
T7 = re.compile(r"docs/live-tests\.md", re.I)

CONTRACT_RULES = (
    ("T4", T4),
    ("T5", T5),
    ("T6", T6),
    ("T7", T7),
)

# Exact historical/archived phrases permitted for T3 (never exempt from T1/T2 or T4-T7).
COMMON_T3_ALLOW = (
    "Pools for CLIProxyAPI",
    "cliproxyapi-model-pools",
    "cpa-pools",
)

SKIP_DIRS = {"design", "scripts"}


def strip_allowed(text, extras=()):
    out = text
    for token in (*COMMON_T3_ALLOW, *extras):
        out = out.replace(token, " ")
    return out


def scan_lines(
    label,
    lines,
    *,
    check_t1_t2=True,
    check_t3=True,
    t3_allow=(),
    skip_t3_predicate=None,
):
    hits = []
    for lineno, line in lines:
        if check_t1_t2:
            for tag, pat in (("T1", T1), ("T2", T2)):
                m = pat.search(line)
                if m:
                    hits.append(f"{label}:{lineno}: {tag} matched {m.group(0)!r}")
        for tag, pat in CONTRACT_RULES:
            m = pat.search(line)
            if m:
                hits.append(f"{label}:{lineno}: {tag} matched {m.group(0)!r}")
        if not check_t3 or (skip_t3_predicate and skip_t3_predicate(line)):
            continue
        cleaned = strip_allowed(line, t3_allow)
        m = T3.search(cleaned)
        if m:
            hits.append(f"{label}:{lineno}: T3 matched {m.group(0)!r}")
    return hits


def read_lines(rel):
    path = os.path.join(root, rel)
    with open(path, encoding="utf-8") as f:
        return list(enumerate(f.read().splitlines(), 1))


def self_test():
    must_fail = [
        ("T1", "models.only-my-names: true"),
        ("T1", "only_my_names"),
        ("T1", "OnlyMyNames"),
        ("T1", "GET /v8/management/provimux/names"),
        ("T1", "provimuxNames"),
        ("T2", "Serve only my names"),
        ("T2", "one name of your own"),
        ("T2", "serves only the names you chose"),
        ("T2", "names you made"),
        ("T2", "names its owner set"),
        ("T2", "your name"),
        ("T3", "Pools are now part of Provimux"),
        ("T3", "https://provimux.providers.dev/#pools"),
        ("T3", "a pool there is a model name"),
        ("T4", "https://providers.dev/api/v1/entries/anthropic/claude-opus-5-5"),
        ("T4", "GET /api/v1/meta"),
        ("T5", "X-Provimux-Protocol: 1"),
        ("T5", "X-Provimux-Protocol: 2"),
        ("T5", "x-provimux-protocol:2"),
        ("T6", "X-Provimux-Account: anthropic-api"),
        ("T6", "X-Provimux-Entry: anthropic/claude-opus-5-5"),
        ("T7", "https://github.com/ngvoicu/pi-cache-keeper/blob/main/docs/live-tests.md#measured-by-us"),
        ("T7", "docs/live-tests.md"),
    ]
    for expected_tag, sample in must_fail:
        hits = scan_lines("fixture", [(1, sample)])
        if not any(f": {expected_tag} " in h for h in hits):
            print(f"self-test failed: expected {expected_tag} on {sample!r}, got {hits}", file=sys.stderr)
            return False

    must_pass = [
        "Pools for CLIProxyAPI",
        "/articles/cliproxyapi-model-pools/",
        'id="cpa-pools"',
        "a model name you set, served under its own name",
        "Serve only virtual models",
        "https://provimux.providers.dev/#virtual-models",
        "https://providers.dev/api/v2/entries/anthropic/claude-opus-5-5",
        "X-Provimux-Protocol: 3",
        "X-Provimux-Protocol: 10",
        "X-Provimux-Keeper-Pin: m; entry=\"anthropic/claude-opus-5-5\"; cache=\"1h\"",
        "https://github.com/ngvoicu/pi-cache-keeper/blob/main/docs/reference.md#measured-costs",
    ]
    for sample in must_pass:
        hits = scan_lines("fixture", [(1, sample)])
        if hits:
            print(f"self-test failed: unexpected match on {sample!r}: {hits}", file=sys.stderr)
            return False
    return True


def is_archived_cpa_plugin_history_html(line):
    stripped = line.strip()
    return (
        stripped.startswith("<p><strong>What it is.</strong> A plugin for ")
        and "CLIProxyAPI" in stripped
    ) or (
        stripped.startswith("<p><strong>My part.</strong> I wrote it. It saves pools as ")
    )


def is_archived_cpa_plugin_history_md(line):
    return (
        line.startswith("**What it is.** A plugin for [CLIProxyAPI]")
        or line.startswith("**My part.** I wrote it. It saves pools as ")
    )


def split_cpa_article_html(rel):
    """Split head + deprecation note (full rules) from historical body (T4-T7 only)."""
    lines = read_lines(rel)
    selected = []
    rest = []
    in_head = True
    saw_note = False
    for item in lines:
        _, line = item
        if in_head:
            selected.append(item)
            if "</head>" in line:
                in_head = False
        elif not saw_note and '<p class="note">' in line:
            selected.append(item)
            saw_note = True
        else:
            rest.append(item)
    if in_head or not saw_note:
        raise RuntimeError(f"{rel}: expected </head> and deprecation <p class=\"note\">")
    return selected, rest


def split_cpa_article_md(rel):
    """Split front matter + deprecation note (full rules) from historical body (T4-T7 only)."""
    lines = read_lines(rel)
    selected = []
    rest = []
    dashes = 0
    saw_note = False
    for item in lines:
        _, line = item
        if dashes < 2:
            selected.append(item)
            if line.strip() == "---":
                dashes += 1
        elif not saw_note and line.startswith("**This plugin is deprecated and archived:**"):
            selected.append(item)
            saw_note = True
        else:
            rest.append(item)
    if dashes < 2 or not saw_note:
        raise RuntimeError(f"{rel}: expected front matter and deprecation note")
    return selected, rest


def discover_files():
    found = []
    for dirpath, dirnames, filenames in os.walk(root):
        dirnames[:] = sorted(d for d in dirnames if not d.startswith(".") and d not in SKIP_DIRS)
        for fn in sorted(filenames):
            if fn.endswith((".html", ".md")) or fn == "llms.txt":
                rel = os.path.relpath(os.path.join(dirpath, fn), root).replace(os.sep, "/")
                found.append(rel)
    return found


if not self_test():
    sys.exit(1)

WORK_T3_ALLOW = (
    "the plugin\u2019s pools-only view",
    "one round green pool",
    "last line into the pool",
)

failures = []
non_historical_count = 0
historical_count = 0

for rel in discover_files():
    if rel == "work/index.html":
        failures += scan_lines(
            rel,
            read_lines(rel),
            t3_allow=WORK_T3_ALLOW,
            skip_t3_predicate=is_archived_cpa_plugin_history_html,
        )
        non_historical_count += 1
    elif rel == "work/index.html.md":
        failures += scan_lines(
            rel,
            read_lines(rel),
            t3_allow=WORK_T3_ALLOW,
            skip_t3_predicate=is_archived_cpa_plugin_history_md,
        )
        non_historical_count += 1
    elif rel == "articles/cliproxyapi-model-pools/index.html":
        head_and_note, body = split_cpa_article_html(rel)
        failures += scan_lines(
            rel,
            head_and_note,
            t3_allow=(
                "the plugin\u2019s Pools only switch",
                "Pools and Aliases for CLIProxyAPI",
                "pools-page.jpg",
                '"keywords": "CLIProxyAPI, CLIProxyAPI plugin, model pools,',
            ),
        )
        failures += scan_lines(rel, body, check_t1_t2=False, check_t3=False)
        historical_count += 1
    elif rel == "articles/cliproxyapi-model-pools/index.html.md":
        head_and_note, body = split_cpa_article_md(rel)
        failures += scan_lines(
            rel,
            head_and_note,
            t3_allow=("the plugin\u2019s Pools only switch",),
        )
        failures += scan_lines(rel, body, check_t1_t2=False, check_t3=False)
        historical_count += 1
    elif rel.startswith("articles/rust-for-java-developers/"):
        # Living guide: check Provimux terms and retired contracts, but not generic DB/memory "pool".
        failures += scan_lines(rel, read_lines(rel), check_t3=False)
        non_historical_count += 1
    elif rel.startswith("articles/") and rel not in ("articles/index.html", "articles/index.html.md"):
        # Historical articles: forbid retired API/protocol/doc links without touching historical prose.
        failures += scan_lines(rel, read_lines(rel), check_t1_t2=False, check_t3=False)
        historical_count += 1
    else:
        failures += scan_lines(rel, read_lines(rel))
        non_historical_count += 1

if failures:
    print("\n".join(failures), file=sys.stderr)
    sys.exit(1)

print(
    f"terms.sh: OK (self-test passed; 0 retired term hits across "
    f"{non_historical_count} non-historical and {historical_count} historical files)"
)
PY
