#!/usr/bin/env bash
# Check ngvoicu.dev for retired Provimux virtual-models terms (T1, T2, T3)
# and verify each pattern fires on a self-test fixture line.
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

# Exact historical/archived phrases permitted for T3 (never exempt from T1/T2).
COMMON_T3_ALLOW = (
    "Pools for CLIProxyAPI",
    "cliproxyapi-model-pools",
    "cpa-pools",
)


def strip_allowed(text, extras=()):
    out = text
    for token in (*COMMON_T3_ALLOW, *extras):
        out = out.replace(token, " ")
    return out


def scan_lines(label, lines, t3_allow=(), skip_t3_predicate=None):
    hits = []
    for lineno, line in lines:
        for tag, pat in (("T1", T1), ("T2", T2)):
            m = pat.search(line)
            if m:
                hits.append(f"{label}:{lineno}: {tag} matched {m.group(0)!r}")
        if skip_t3_predicate and skip_t3_predicate(line):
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


def article_html_checked_lines(rel):
    """Return the article head (metadata/descriptions) and deprecation note only; skip historical body."""
    lines = read_lines(rel)
    selected = []
    in_head = True
    for lineno, line in lines:
        if in_head:
            selected.append((lineno, line))
            if "</head>" in line:
                in_head = False
        elif '<p class="note">' in line:
            selected.append((lineno, line))
            break
    if in_head or not any('<p class="note">' in l for _, l in selected):
        raise RuntimeError(f"{rel}: expected </head> and deprecation <p class=\"note\">")
    return selected


def article_md_checked_lines(rel):
    """Return the article front matter and deprecation note only; skip historical body."""
    lines = read_lines(rel)
    selected = []
    dashes = 0
    for lineno, line in lines:
        if dashes < 2:
            selected.append((lineno, line))
            if line.strip() == "---":
                dashes += 1
        elif line.startswith("**This plugin is deprecated and archived:**"):
            selected.append((lineno, line))
            break
    if dashes < 2 or not any(l.startswith("**This plugin is deprecated and archived:**") for _, l in selected):
        raise RuntimeError(f"{rel}: expected front matter and deprecation note")
    return selected


if not self_test():
    sys.exit(1)

failures = []

failures += scan_lines(
    "work/index.html",
    read_lines("work/index.html"),
    t3_allow=(
        "the plugin\u2019s pools-only view",
        "one round green pool",
        "last line into the pool",
    ),
    skip_t3_predicate=is_archived_cpa_plugin_history_html,
)
failures += scan_lines(
    "work/index.html.md",
    read_lines("work/index.html.md"),
    t3_allow=(
        "the plugin\u2019s pools-only view",
        "one round green pool",
        "last line into the pool",
    ),
    skip_t3_predicate=is_archived_cpa_plugin_history_md,
)

for rel in ("index.html", "index.html.md", "articles/index.html", "articles/index.html.md", "llms.txt"):
    failures += scan_lines(rel, read_lines(rel))

failures += scan_lines(
    "articles/cliproxyapi-model-pools/index.html",
    article_html_checked_lines("articles/cliproxyapi-model-pools/index.html"),
    t3_allow=(
        "the plugin\u2019s Pools only switch",
        "Pools and Aliases for CLIProxyAPI",
        "pools-page.jpg",
        '"keywords": "CLIProxyAPI, CLIProxyAPI plugin, model pools,',
    ),
)
failures += scan_lines(
    "articles/cliproxyapi-model-pools/index.html.md",
    article_md_checked_lines("articles/cliproxyapi-model-pools/index.html.md"),
    t3_allow=(
        "the plugin\u2019s Pools only switch",
    ),
)

if failures:
    print("\n".join(failures), file=sys.stderr)
    sys.exit(1)

print("terms.sh: OK (self-test passed; 0 retired term hits across 9 checked files)")
PY
