#!/usr/bin/env bash
# language-model-check.sh — guard the German-default / English-translation model.
#
# This IG renders in GERMAN by default (sushi-config.yaml
# `i18n-default-lang: de`) with an ENGLISH translation under
# `input/translations/en/`. KDS-Governance v4.0 §4.4 (Sprachvarianten) has the
# implementation guides written primarily in German, and always in German in
# their first version; on 2026-12-15 the maintainers decided to set the default
# language accordingly. The module template ships the inverted model (English
# default), so template-derived prose that calls English the
# default/leading/authoritative/source language, presents a German page as the
# translation of an English one or names a German translation folder
# contradicts the shipped configuration; it fails here instead of shipping to
# readers.
#
# History: up to 2027.0.0-ballot.rc1 the guide was German only (Simplifier). A
# German default with an English translation existed only on the migration
# branch and in the previews of its pull requests (from 2026-08-30, MII
# Release-2027 "IG Umbau – DE First"). Commit cf051a410 (PR #52, 2026-09-13)
# made the migration branch English-first, to align with four sibling modules,
# before PR #50 brought the migration to the default branch; 2027.0.0-ballot.rc2,
# -ballot and -ballot.2 were published English-first. The guide is German-first
# from 2027.0.0-rc.1 on. If the decision changes, change this file and
# sushi-config.yaml together.
#
#   scripts/language-model-check.sh        # check the configuration and the tracked text files
#
# Exit 0 = clean, 1 = finding, >1 = git or grep failed. Run by
# .github/workflows/convention-check.yml.
#
# What it checks:
#   1. The configuration: sushi-config.yaml sets `i18n-default-lang: de`,
#      `i18n-lang` to `en` alone (inline or as a block list) and lists
#      `input/translations/en` under `translation-sources`, and git tracks no
#      file in a German translation folder (input/translations/de/). A further
#      language changes the language decision: extend this check in the same
#      commit (docs/recipes/add-translation.md, "Adding a third language").
#   2. PATTERNS, in every tracked text file except input/translations/en/**,
#      migration-log/** (the historical record of the migration, which quotes the
#      template's model) and this file. Binary files are skipped (`git grep -I`).
#   3. EN_PATTERNS, in input/translations/en/**: a shorter list of phrases that
#      are never legitimate in the English translation. Its headers name
#      "English" next to "default" ("English translation of the German default
#      page"), so PATTERNS cannot run on it.
#   4. Both lists once more on adjacent-line pairs, comment markers stripped, so
#      a phrase split by a line break is caught. A pair is reported only when
#      neither of its two lines matches on its own.
#   5. The header rule: every English page and intro note and the English menu
#      name their German default page in one fixed form, "English translation of
#      the German default page input/<dir>/<file>" (whitespace normalised).
#
# Curated, not exhaustive: a wording outside the lists passes. When a new
# wording occurs, add a pattern; do not weaken the existing ones. Legitimate hits
# go in ALLOW below, one "<path>|<substring>" per entry — do NOT weaken PATTERNS.
# For a pair hit, the substring is matched against the joined text.
#
# Bash 3.2 compatible.
set -u
cd "$(dirname "$0")/.." || exit 1

# Phrases that assert the wrong language model, outside the English translation.
# The first entries were actual defects in this repository or its template; the
# German ones and the spelled-out forms cover the wordings of the English-default
# phase of this module. The three after "german twin/mirror" catch a German
# default page that calls itself the translation of an English page; the first
# of them only at the start of a line or comment, where a header states what
# its page is (in running text, "the English translation of a page under
# input/translations/en/" is legitimate; if a line break puts "translation of
# … input/translations/en/" at the start of a line, it is reported too: rewrap
# the sentence).
#
# Word boundaries are written as `[^A-Za-z]` / `(^|[^A-Za-z])` / `([^A-Za-z]|$)`,
# NOT as `\b`: git's built-in regex engine is not the GNU one, and it silently
# matches nothing for a `\b` pattern on some platforms — a guard that quietly
# under-matches is worse than no guard. The sibling ig-template-mii-kds script
# writes them the same way. A capital umlaut is written out (`(ü|Ü)`): without a
# UTF-8 locale, -i does not fold it.
PATTERNS=(
  'english[^.]{0,30}[^A-Za-z](default|leading|authoritative|binding)([^A-Za-z]|$)'
  'english[^A-Za-z]{0,6}(is|stays|remains|as)?[^A-Za-z]{0,6}(the[^A-Za-z]{0,6})?(source|original)([^A-Za-z]|$)'
  'english[^.]{0,25}[^A-Za-z]the (source|original)([^A-Za-z]|$)'
  'falls? back to english'
  'leave it english'
  'english-led([^A-Za-z]|$)'
  'english starter page'
  '(^|[^A-Za-z])en-default([^A-Za-z]|$)'
  '(^|[^A-Za-z])en-first([^A-Za-z]|$)'
  'english[- ]first'
  'back to de-default'
  'leads? in english'
  'default[^.]{0,20}\(english\)'
  'default language[^.]{0,6}(is|:)[^A-Za-z]{1,3}english'
  'german[^A-Za-z]{1,3}(twin|mirror)'
  '^[^A-Za-z]*((ü|Ü)bersetzung|translation) (der|des|von|of)[^.]{0,40}input/translations/en/'
  'ausgangsseite[^.,;]{0,30}englisch'
  '(dieses?|this) (seite|page|datei|file|note|menu|menü) (ist|is) (die|eine|the|a|an) (deutsche |german )?((ü|Ü)bersetzung|translation)'
  '(deutsche|german) ((ü|Ü)bersetzung|translation) (der|des|of|von)'
  'englisch \(standardsprache\)'
  'englische?[^A-Za-z]{1,3}(ist|bleibt)[^A-Za-z]{1,3}(die[^A-Za-z]{1,3})?standardsprache'
  'standardsprache[ :(]{1,3}(ist )?englisch'
  'standardsprache[^.,;)]{0,30}[^A-Za-z](ist|bleibt|war)[^A-Za-z]{1,3}englisch'
  'englisch[^A-Za-z]{1,3}als[^A-Za-z]{1,3}standardsprache'
  'englische[nr]?[^A-Za-z]{1,3}standardsprache'
  'englische[nr]? (standard|ausgangs|quell)(sprach)?seite'
  'englischsprachig\*{0,2} \(standardsprache'
  'i18n-default-lang:[^A-Za-z]{0,6}en([^A-Za-z]|$)'
  'i18n-lang:[^]]{0,20}[^A-Za-z]de([^A-Za-z]|$)'
  '(^|[^A-Za-z])translations/de([^A-Za-z]|$)'
  'translations_de\.json'
)

# Phrases that are never legitimate in the English translation
# (input/translations/en/**): a page or catalogue that calls English the default
# language or itself the default page, or points to a German translation.
EN_PATTERNS=(
  '(^|[^A-Za-z])en-first([^A-Za-z]|$)'
  'english[- ]first'
  'english default'
  'default[^.]{0,20}\(english\)'
  'english (is|as|remains|stays) the (default|leading|source|original|authoritative|binding)'
  'default language[^.]{0,6}(is|:)[^A-Za-z]{1,3}english'
  '(this|it) (page )?is the default'
  '^[^A-Za-z]*default (page|note|menu):'
  'english-language\*{0,2} \(default'
  'leads? in english'
  'falls? back to en(glish)?([^A-Za-z]|$)'
  'german translation'
  '(^|[^A-Za-z])translations/de([^A-Za-z]|$)'
  '^# en -> de'
)

# Reviewed exceptions: "<path>|<substring of the offending line>", one per line.
# A module author writing their own prose can record a legitimate hit here
# without blanking a whole file from the scan.
# - The template test asserts the template's own (English-default) model and
#   runs only in the template repository.
# - The self-check-substitute test fixture keeps the template layout.
# - The released 2027.0.0-ballot.rc2 section of the English changelog records
#   the model that version was published with; released sections stay unchanged.
# - The how-to documents quote the header form of section 5 for contributors to
#   copy.
ALLOW='scripts/publication-url-consistency.template-test.mjs|English-default with German
scripts/publication-url-consistency.template-test.mjs|i18n-default-lang: en
scripts/publication-url-consistency.template-test.mjs|i18n-lang:
scripts/self-check-substitute.test.mjs|fall back to English titles
input/translations/en/pagecontent/changes.md|English as the default language, German translation
input/translations/README.md|<!-- English translation of the German default page input/
docs/recipes/add-translation.md|<!-- English translation of the German default page input/
docs/recipes/render-profiles.md|<!-- English translation of the German default page input/'

MAIN_PATHS=(. ':(exclude)input/translations/en' ':(exclude)migration-log'
            ':(exclude)scripts/language-model-check.sh')
EN_PATHS=(input/translations/en)

tmp="$(mktemp -d)" || exit 2
trap 'rm -rf "$tmp"' EXIT

fail() { # <rc> <message>: stop on a tool error, never report it as clean
  echo "ERROR: $2 (exit $1)." >&2
  exit "$1"
}

# --- 1. configuration ------------------------------------------------------
config=""
grep -q -E "^[[:space:]]+i18n-default-lang:[[:space:]]*[\"']?de[\"']?[[:space:]]*(#.*)?\$" sushi-config.yaml ||
  config="${config}sushi-config.yaml: i18n-default-lang is not de
"
# i18n-lang, inline (`i18n-lang: [en]`) or as a block list: exactly `en`. Both
# lists may quote their values and hold comment or blank lines.
awk -v q="'" '/^[ \t]*i18n-lang:/ {
       seen = 1; v = $0
       sub(/^[ \t]*i18n-lang:[ \t]*/, "", v); sub(/[ \t]*#.*$/, "", v)
       if (v == "") { inlist = 1 } else { gsub(/[][ \t"]/, "", v); gsub(q, "", v); langs = v }
       next }
     inlist && /^[ \t]*(#.*)?$/ { next }
     inlist && /^[ \t]*-[ \t]/ { v = $2; gsub(/"/, "", v); gsub(q, "", v)
       langs = langs (langs == "" ? "" : ",") v; next }
     { inlist = 0 }
     END { exit (seen && langs == "en") ? 0 : 1 }' sushi-config.yaml ||
  config="${config}sushi-config.yaml: i18n-lang is not exactly [en]
"
awk -v q="'" '/^[ \t]*translation-sources:/ { inlist = 1; next }
     inlist && /^[ \t]*(#.*)?$/ { next }
     inlist && /^[ \t]*-[ \t]/ { v = $2; gsub(/"/, "", v); gsub(q, "", v)
       if (v == "input/translations/en") ok = 1; next }
     { inlist = 0 }
     END { exit ok ? 0 : 1 }' sushi-config.yaml ||
  config="${config}sushi-config.yaml: input/translations/en is not listed under translation-sources
"
tracked="$(git ls-files -- input/translations/de)" || fail 2 "git ls-files failed"
[ -z "$tracked" ] ||
  config="${config}tracked files in the German translation folder input/translations/de/:
${tracked}
"

# --- 2./3. single lines ----------------------------------------------------
lines() { # <pattern-array-name> <pathspec>...: appends "path:line:text" hits to $hits
  local name="$1" p rc out
  shift
  local args=()
  eval 'for p in "${'"$name"'[@]}"; do args+=(-e "$p"); done'
  out="$(git grep -n -I -i -E "${args[@]}" -- "$@")"
  rc=$?
  [ "$rc" -le 1 ] || fail "$rc" "git grep failed"
  [ -z "$out" ] || hits="${hits}${out}
"
}

# --- 4. adjacent-line pairs ------------------------------------------------
pairs() { # <pattern-array-name> <pathspec>...: appends "(wrapped) path:N-M:joined" hits to $hits
  local name="$1" p rc n loc f l matches
  shift
  local args=() files=()
  eval 'for p in "${'"$name"'[@]}"; do args+=(-e "$p"); done'
  git grep -z -I -l -e '' -- "$@" > "$tmp/files"
  rc=$?
  [ "$rc" -le 1 ] || fail "$rc" "git grep failed"
  while IFS= read -r -d '' p; do files+=("./$p"); done < "$tmp/files"
  [ "${#files[@]}" -gt 0 ] || return 0
  # One line per pair: line N and N+1 of a file, each without its leading
  # comment or list marker, joined by a space; the location goes to a second
  # file with the same line numbers, so the patterns never see a file name.
  awk -v T="$tmp/pairs" -v I="$tmp/index" '
    FNR == 1 { p = "" }
    { c = $0; sub(/^[ \t]*(#+|\/\/+|<!--|\*|-|>|\|)?[ \t]*/, "", c) }
    FNR > 1 { print p " " c > T; print substr(FILENAME, 3) ":" (FNR - 1) > I }
    { p = c }' "${files[@]}" || fail 2 "awk failed"
  [ -f "$tmp/pairs" ] || return 0
  matches="$(grep -n -i -E "${args[@]}" "$tmp/pairs")"
  rc=$?
  [ "$rc" -le 1 ] || fail "$rc" "grep failed"
  while IFS= read -r p; do
    [ -n "$p" ] || continue
    n="${p%%:*}"
    loc="$(sed -n "${n}p" "$tmp/index")"
    f="${loc%:*}"
    l="${loc##*:}"
    # Either line on its own is the single-line pass's business.
    sed -n "${l}p;$((l + 1))p" "$f" | grep -q -i -E "${args[@]}" && continue
    hits="${hits}(wrapped) ${f}:${l}-$((l + 1)):${p#*:}
"
  done <<EOF
$matches
EOF
  rm -f "$tmp/pairs" "$tmp/index"
}

hits=""
lines PATTERNS "${MAIN_PATHS[@]}"
lines EN_PATTERNS "${EN_PATHS[@]}"
pairs PATTERNS "${MAIN_PATHS[@]}"
pairs EN_PATTERNS "${EN_PATHS[@]}"

status=0
if [ -n "$config" ]; then
  printf '%s' "$config"
  status=1
fi
while IFS= read -r hit; do
  [ -n "$hit" ] || continue
  h="${hit#(wrapped) }"
  f="${h%%:*}"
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

# --- 5. header rule --------------------------------------------------------
english="$(git ls-files -- 'input/translations/en/pagecontent/*.md' \
  'input/translations/en/intro-notes/*.md' 'input/translations/en/includes/menu.xml')" ||
  fail 2 "git ls-files failed"
while IFS= read -r f; do
  [ -n "$f" ] || continue
  want="English translation of the German default page input/${f#input/translations/en/}"
  if ! tr -s ' \t\n' '   ' < "$f" | grep -q -F "$want"; then
    echo "$f: header missing: \"$want\""
    status=1
  fi
done <<EOF
$english
EOF

if [ "$status" != 0 ]; then
  cat >&2 <<'MSG'

Language-model finding (see the lines above).

This IG is German-default with an English translation (DE-first):
  - input/pagecontent/**            German  — the source pages
  - input/intro-notes/**            German  — the source intro notes
  - input/includes/menu.xml         German  — the source menu
  - input/translations/en/**        English — the translation, renders on /en/
sushi-config.yaml sets i18n-default-lang: de, i18n-lang: [en] and the
translation source input/translations/en; there is no input/translations/de/.
Every English page, intro note and the English menu carries the header
"English translation of the German default page input/<dir>/<file>". The module
template ships the inverted model, and this module published
2027.0.0-ballot.rc2 to -ballot.2 English-first, so inherited prose is the usual
source of a hit — rewrite it, never the facts.

If a hit is legitimate, add it to ALLOW in scripts/language-model-check.sh with a
reason in the commit message. Do not widen the exclusions or relax PATTERNS.
ALLOW does not cover the configuration lines (sushi-config.yaml, the German
translation folder): fix the configuration. A further language under i18n-lang
changes the language decision; extend section 1 of this script in the same
commit (docs/recipes/add-translation.md, "Adding a third language").
MSG
else
  echo "language-model-check: German default configured, no English-default residue found, English headers complete."
fi
exit "$status"
