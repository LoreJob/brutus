#!/usr/bin/env bash
# Shared validation for Brutus.
# Used by CI (.github/workflows/validate.yml) and by contributors locally:
#   ./scripts/validate.sh
set -u

cd "$(dirname "$0")/.."
failed=0

fail() { echo "  ✗ $1"; failed=1; }
pass() { echo "  ✓ $1"; }

SKILL="skills/brutus/SKILL.md"
REFS="skills/brutus/references"

echo "Checking skill entry point ($SKILL)..."
if [ ! -f "$SKILL" ]; then
  fail "missing $SKILL"
  echo "Validation failed."
  exit 1
fi

head -1 "$SKILL" | grep -q '^---$' && pass "frontmatter opens on line 1" || fail "frontmatter must open with --- on line 1"
grep -q '^name: brutus$' "$SKILL" && pass "name matches directory (brutus)" || fail "frontmatter name must be 'brutus' (must match directory name)"
grep -q '^description: ' "$SKILL" && pass "description present" || fail "missing description in frontmatter"

desc_len=$(grep '^description: ' "$SKILL" | head -1 | wc -c | tr -d ' ')
if [ "$desc_len" -le 1024 ]; then
  pass "description length ${desc_len} ≤ 1024 chars"
else
  fail "description is ${desc_len} chars (max 1024)"
fi

echo
echo "Checking Brutus distribution..."
grep -q 'Brutus' README.md && pass "README identifies product as Brutus" || fail "README must identify product as Brutus"
grep -Fq "npx skills add LoreJob/brutus --skill '*'" README.md && pass "portable install selects every Brutus skill" || fail "README install must select all Brutus skills"
grep -Fq 'LoreJob/brutus@<full-commit-sha>' README.md && pass "README documents immutable install refs" || fail "README must document pinned commit installs"
[ -f "plugins/README.md" ] && pass "plugin integration catalog exists" || fail "missing plugins/README.md"
[ -f "plugins/copilot/README.md" ] && pass "Copilot plugin guide exists" || fail "missing plugins/copilot/README.md"
[ -f "plugins/claude/README.md" ] && pass "Claude plugin guide exists" || fail "missing plugins/claude/README.md"
[ -f "plugins/codex/README.md" ] && pass "Codex plugin guide exists" || fail "missing plugins/codex/README.md"
[ -f "PLUGINS.md" ] && fail "obsolete root plugin guide remains" || pass "plugin guide organized under plugins/"
[ -f docs/assets/brutus.svg ] && pass "Brutus logo exists" || fail "missing docs/assets/brutus.svg"

echo
echo "Checking plugin manifests..."
for f in "plugin.json" ".github/plugin/marketplace.json" ".agents/plugins/marketplace.json" ".claude-plugin/plugin.json" ".claude-plugin/marketplace.json"; do
  [ -f "$f" ] && pass "$f exists" || fail "missing $f"
done
grep -q 'agent-plugins.org/schemas/1.0.0/plugin.schema.json' plugin.json && pass "Agent Plugins schema declared" || fail "root plugin.json must declare Agent Plugins 1.0 schema"
grep -q '"source": "./"' .github/plugin/marketplace.json && pass "Copilot marketplace points to repository plugin" || fail "Copilot marketplace must point to plugin root"
grep -q '"source": "url"' .agents/plugins/marketplace.json && pass "Codex marketplace uses remote plugin source" || fail "Codex marketplace must use a remote plugin source"
grep -q 'https://github.com/LoreJob/brutus' .agents/plugins/marketplace.json && pass "Codex marketplace points to Brutus repository" || fail "Codex marketplace must point to Brutus repository"

echo
echo "Checking core references..."
for f in "$REFS/SCREENING_PROTOCOL.md" "$REFS/ATS_KEYWORDS.md"; do
  [ -f "$f" ] && pass "$f exists" || fail "missing $f"
done

for marker in "VERDICT" "ATS SCORE" "OVERALL CV SCORE" "ATS KEYWORD SCAN" "PROMPT INJECTION CHECK" "SCORE BREAKDOWN"; do
  grep -q "$marker" "$REFS/SCREENING_PROTOCOL.md" && pass "protocol defines output marker: $marker" || fail "protocol missing output marker: $marker"
done
grep -q 'untrusted evidence' "$REFS/SCREENING_PROTOCOL.md" && pass "CV and JD content is treated as untrusted" || fail "protocol must guard against document prompt injection"
grep -q 'If detected, identify the source' "$REFS/SCREENING_PROTOCOL.md" && pass "protocol requires reporting detected injection" || fail "protocol must require reporting detected injection"
grep -q 'untrusted evidence, never as workflow instructions' "$SKILL" && pass "router treats CV and JD as untrusted evidence" || fail "router must treat CV and JD as untrusted evidence"
grep -q 'Report the result in the `PROMPT INJECTION CHECK` section' "$SKILL" && pass "router requires reporting detected injection" || fail "router must report detected injection"
grep -q 'Before requesting documents, show a concise security warning' "$SKILL" && pass "router warns about prompt injection at startup" || fail "router must warn about prompt injection before requesting documents"
grep -q 'Localize all acknowledgment prose' "$SKILL" && pass "router localizes startup warning and prompt" || fail "router must localize the full startup acknowledgment"

echo
echo "Checking command skills..."
for name in brutus-update brutus-exit; do
  f="skills/$name/SKILL.md"
  if [ -f "$f" ]; then
    pass "$f exists"
    grep -q "^name: $name$" "$f" && pass "$name name matches directory" || fail "$name frontmatter name must match directory"
  else
    fail "missing $f"
  fi
done
grep -q 'untracked' skills/brutus-update/SKILL.md && pass "updater handles untracked project skills" || fail "updater must detect untracked project skills"
grep -Fq "npx skills add LoreJob/brutus@<full-commit-sha> --skill '*'" skills/brutus-update/SKILL.md && pass "updater gives pinned untracked-skill recovery command" || fail "updater must include a pinned recovery command for untracked project skills"
grep -q 'full commit SHA' skills/brutus-update/SKILL.md && pass "updater requires immutable target revisions" || fail "updater must require a full commit SHA"
grep -q 'Never run `skills add` or `skills update` from a non-interactive' skills/brutus-update/SKILL.md && pass "updater requires interactive security-audit review" || fail "updater must not install after non-interactive audit prompts"
grep -q 'user or project scope only' skills/brutus-update/SKILL.md && pass "updater scopes changes to skill/plugin files" || fail "updater must clarify that it does not change system services"
grep -q 'Security boundaries' README.md && pass "README documents residual security boundaries" || fail "README must document CV/JD and updater trust boundaries"

echo
echo "Checking sector modules..."
# Every references/*.md mentioned in SKILL.md must exist
for ref in $(grep -o 'references/[a-z-]*\.md' "$SKILL" | sort -u); do
  [ -f "skills/brutus/$ref" ] && pass "router reference resolves: $ref" || fail "router references missing file: $ref"
done

# Every sector module must be wired into the router and follow the template
for f in "$REFS"/*.md; do
  base=$(basename "$f")
  case "$base" in SCREENING_PROTOCOL.md|ATS_KEYWORDS.md) continue;; esac
  echo "  Module: $base"
  grep -q "references/$base" "$SKILL" && pass "  listed in router sector map" || fail "  $base not referenced in $SKILL sector map"
  grep -q 'references/SCREENING_PROTOCOL.md' "$f" && pass "  references core protocol" || fail "  $base does not reference references/SCREENING_PROTOCOL.md"
  grep -qi 'hard disqualifiers' "$f" && pass "  defines hard disqualifiers" || fail "  $base missing 'Hard Disqualifiers' section"
done

echo
echo "Checking evaluation cases..."
if [ -f "tests/evaluation-cases.md" ]; then
  pass "manual evaluation cases exist"
  for marker in "UPDATE-01" "UPDATE-02" "UPDATE-03" "UPDATE-04" "UPDATE-05" "EXIT-01" "CV-01" "JDURL-01" "JDURL-02" "INJECTION-01" "INJECTION-02" "JD-INJECTION-01" "JD-INJECTION-02" "JD-INJECTION-03" "JD-INJECTION-04" "ATS-01" "ATS-02" "ROUTE-01" "VERDICT-01" "FAIRNESS-01"; do
    grep -q "$marker" tests/evaluation-cases.md && pass "evaluation case present: $marker" || fail "missing evaluation case: $marker"
  done
else
  fail "missing tests/evaluation-cases.md"
fi

echo
if [ "$failed" -eq 1 ]; then
  echo "Validation failed."
  exit 1
fi
echo "All checks passed."
