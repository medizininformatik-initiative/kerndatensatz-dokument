#!/usr/bin/env bash
# module-language-check.sh — guard the English-default / German-translation model.
#
# This IG renders in ENGLISH by default (sushi-config.yaml
# `i18n-default-lang: en`) with a GERMAN translation under
# `input/translations/de/`, matching the other MII KDS modules —
# kerndatensatz-basis, kerndatensatz-meta, kerndatensatzmodul-biobank and
# kerndatensatzmodul-medikation all ship exactly this configuration. Prose that
# calls German the default/leading/authoritative/source language — or names
# `input/translations/en/` — contradicts the shipped configuration; it fails
# here instead of shipping to readers.
#
# NOTE: this reverses the module's earlier German-first setting, which
# implemented the MII Release-2027 "IG Umbau – DE First" decision and
# KDS-Governance v4 §4.4. The owner directed the change on 2026-09-12 to align
# with the four sibling modules. 2027.0.0-rc.1 was released German-first again
# (decision 2026-12-15); the maintainer switched back to English-first on
# 2026-12-17. If the German-first decision is reasserted, flip this file and
# sushi-config.yaml back together.
#
# It also checks the structure: the three language settings in
# sushi-config.yaml, that git tracks nothing under input/translations/en/, and
# that every German twin under input/translations/de/{pagecontent,intro-notes}
# and its menu has an English source and the header
# "German translation of the English default page <source path>".
#
#   scripts/module-language-check.sh        # scan the tracked text files
#
# Exit 0 = clean, 1 = residue found. Run by .github/workflows/convention-check.yml.
#
# Legitimate hits go in ALLOW below, one "<path>|<substring>" per entry — do NOT
# weaken PATTERNS.
#
# Not scanned: input/translations/de/** (the German translation itself),
# migration-log/** (the historical record of the migration, which quotes the
# template's model), this file and its tests (which quote the patterns). Binary files are skipped by `git grep -I`.
#
# Bash 3.2 compatible.
set -u
cd "$(dirname "$0")/.." || exit 1

# Phrases that assert the wrong language model. Curated, not fuzzy: every entry
# below was an actual defect in this repo.
#
# Word boundaries are written as `[^A-Za-z]` / `(^|[^A-Za-z])` / `([^A-Za-z]|$)`,
# NOT as `\b`: git's built-in regex engine is not the GNU one, and it silently
# matches nothing for a `\b` pattern on some platforms — a guard that quietly
# under-matches is worse than no guard. The sibling ig-template-mii-kds script
# writes them the same way.
PATTERNS=(
  'german[^.]{0,30}[^A-Za-z](default|leading|authoritative|binding)([^A-Za-z]|$)'
  'german[^A-Za-z]{0,6}(is|stays|remains|as)?[^A-Za-z]{0,6}(the[^A-Za-z]{0,6})?(source|original)([^A-Za-z]|$)'
  'german[^.]{0,25}[^A-Za-z]the (source|original)([^A-Za-z]|$)'
  'falls back to german'
  'leave it german'
  'german-led([^A-Za-z]|$)'
  'german starter page'
  '(^|[^A-Za-z])de-default([^A-Za-z]|$)'
  'back to en-default'
  'deutsch \(standardsprache\)'
  'i18n-default-lang:[^A-Za-z]{0,6}de([^A-Za-z]|$)'
  'i18n-lang:[^]]{0,20}[^A-Za-z]en([^A-Za-z]|$)'
  'input/translations/en([^A-Za-z]|$)'
)

# Reviewed exceptions: "<path>|<substring of the offending line>", one per line.
# A module author writing their own prose can record a legitimate hit here
# without blanking a whole file from the scan.
ALLOW='scripts/module-language-check.sh|IG Umbau
scripts/module-language-check.sh|i18n-default-lang
scripts/module-language-check.sh|input/translations/en
input/pagecontent/changes.md|German is the default language
input/pagecontent/changes.md|named German as the default
input/pagecontent/changes.md|rendered in German by default
AGENTS.md|it fails on prose that calls German the default'

# Structural checks: the configuration, the translation folder and the header
# of every German twin. A failure here is reported, then the prose scan runs.
sstatus=0
cfg=sushi-config.yaml
# yaml_list KEY: the items of the two-space-indented block list KEY in
# sushi-config.yaml, one per line, quotes stripped; comment and blank lines
# inside the list are skipped. An inline list ("KEY: [a, b]") prints
# "INLINE:<value>", which never equals an expected value.
yaml_list() {
  awk -v key="$1" '
    $0 ~ "^  " key ":[[:space:]]*(#.*)?$" { f=1; next }
    $0 ~ "^  " key ":" { sub("^  " key ":[[:space:]]*", ""); print "INLINE:" $0; next }
    f && /^[[:space:]]*(#.*)?$/ { next }
    f && /^    - / { v=$0; sub(/^    - [[:space:]]*/, "", v); sub(/[[:space:]]*#.*$/, "", v); gsub(/["\047]/, "", v); print v; next }
    { f=0 }' "$cfg"
}
if ! grep -q -E "^  i18n-default-lang:[[:space:]]*[\"']?en[\"']?[[:space:]]*(#.*)?\$" "$cfg"; then
  echo "$cfg: i18n-default-lang is not 'en'"; sstatus=1
fi
if [ "$(yaml_list i18n-lang)" != "de" ]; then
  echo "$cfg: i18n-lang must list exactly 'de'"; sstatus=1
fi
if [ "$(yaml_list translation-sources)" != "input/translations/de" ]; then
  echo "$cfg: translation-sources must list exactly 'input/translations/de'"; sstatus=1
fi
tracked_en="$(git ls-files -- input/translations/en)" || { echo "ERROR: git ls-files failed." >&2; exit 2; }
if [ -n "$tracked_en" ]; then
  echo "git tracks files under input/translations/en/:"; echo "$tracked_en"; sstatus=1
fi
twins="$(git -c core.quotePath=false ls-files -- input/translations/de/pagecontent \
  input/translations/de/intro-notes input/translations/de/includes/menu.xml)" \
  || { echo "ERROR: git ls-files failed." >&2; exit 2; }
# The header is matched literally (grep -F) with its terminating character:
# "German translation of the English default page <src>." for pages and intro
# notes, "German translation of <src> (" for the menu.
while IFS= read -r twin; do
  [ -n "$twin" ] || continue
  src="input/${twin#input/translations/de/}"
  case "$twin" in
    */includes/menu.xml) want="German translation of $src (";;
    *) want="German translation of the English default page $src.";;
  esac
  if [ ! -f "$src" ]; then
    echo "$twin: German twin without English source $src"; sstatus=1
  elif ! tr '\r\n' '  ' < "$twin" | tr -s ' ' | grep -q -F -e "<!-- $want"; then
    echo "$twin: header '$want' missing"; sstatus=1
  fi
done <<EOF_TWINS
$twins
EOF_TWINS

args=()
for pattern in "${PATTERNS[@]}"; do
  args+=(-e "$pattern")
done

hits="$(git grep -n -I -i -E "${args[@]}" -- . \
  ':(exclude)input/translations/de' \
  ':(exclude)migration-log' \
  ':(exclude)scripts/language-model-check.sh' \
  ':(exclude)scripts/module-language-check.sh' \
  ':(exclude)scripts/module-language-check.test.mjs')"
rc=$?

# git grep exits 0 on a hit, 1 on no hit, and >1 on an error. The error case
# must not be mistaken for a clean tree, so the status is handled explicitly.
case "$rc" in
  1)
    if [ "$sstatus" != 0 ]; then
      echo "module-language-check: structural check failed (see the lines above)." >&2
      exit 1
    fi
    echo "module-language-check: no German-default residue found."; exit 0;;
  0) ;;
  *) echo "ERROR: git grep failed (exit $rc)." >&2; exit "$rc";;
esac

status=0
while IFS= read -r hit; do
  [ -n "$hit" ] || continue
  f="${hit%%:*}"
  allowed=0
  while IFS= read -r entry; do
    [ -n "$entry" ] || continue
    case "$entry" in
      "$f|"*)
        needle="${entry#*|}"
        case "$hit" in *"$needle"*) allowed=1;; esac;;
    esac
  done <<EOF
$ALLOW
EOF
  [ "$allowed" = 1 ] && continue
  echo "$hit"
  status=1
done <<EOF
$hits
EOF

if [ "$status" != 0 ]; then
  cat >&2 <<'MSG'

German-default language residue found (see the lines above).

This IG is English-default with a German translation:
  - input/pagecontent/**            English — the source
  - input/translations/de/**        German  — the translation, renders on /de/
  - input/includes/menu.xml         English — the source menu
There is no input/translations/en/. Prose written while the module was
German-first is the usual source of a hit — rewrite it, never the facts.

If a hit is legitimate, add it to ALLOW in scripts/module-language-check.sh with a
reason in the commit message. Do not widen the exclusions or relax PATTERNS.
MSG
elif [ "$sstatus" != 0 ]; then
  echo "module-language-check: structural check failed (see the lines above)." >&2
  status=1
else
  echo "module-language-check: no German-default residue found."
fi
exit "$status"
