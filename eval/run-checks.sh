#!/usr/bin/env bash
set -euo pipefail

root_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root_dir"

failures=0
check_file() {
  if [[ ! -f "$1" ]]; then
    printf 'MISSING %s\n' "$1"
    failures=$((failures + 1))
  fi
}
check_text() {
  local needle="$1"
  local file="$2"
  if ! rg -F --quiet "$needle" "$file"; then
    printf 'MISSING TEXT %s in %s\n' "$needle" "$file"
    failures=$((failures + 1))
  fi
}

required_files=(
  SKILL.md README.md CHANGELOG.md LICENSE agents/openai.yaml
  references/workflow.md references/frontend-react-typescript.md
  references/routing.md references/system-understanding.md
  references/engineering-decision-chain.md references/algorithm-math-implementation.md
  references/robotics-ros2.md references/python-backend.md
  references/autonomous-reconstruction.md references/viva.md references/checkpoints.md
  references/evidence-and-verification.md references/templates.md
  eval/checklist.md eval/fixtures/react-compatibility.md
  eval/fixtures/robotics-ros2.md eval/fixtures/reconstruction.md
  eval/fixtures/checkpoint.md
)
for file in "${required_files[@]}"; do check_file "$file"; done

check_text 'name: personal-learning-code-review' SKILL.md
check_text 'Learning' SKILL.md
check_text 'Assisted' SKILL.md
check_text 'Delivery' SKILL.md
check_text 'Mode × Scope × Domain' SKILL.md
check_text 'Problem → Root Cause → Constraints → Alternatives → Trade-offs → Decision → Implementation → Evidence → Limitations' SKILL.md
check_text 'React/TypeScript' SKILL.md
check_text 'exactly two checkpoint questions' SKILL.md
check_text 'MIT License' LICENSE

for fixture in eval/fixtures/*.md; do
  check_text 'id:' "$fixture"
  check_text 'mode:' "$fixture"
  check_text 'expected_route:' "$fixture"
done

if command -v ruby >/dev/null 2>&1; then
  ruby -e 'require "yaml"; YAML.load_file("agents/openai.yaml"); Dir["eval/fixtures/*.md"].each { |p| YAML.load_file(p) }'
  printf 'PASS YAML parsing (Ruby)\n'

  ruby -e 'Dir["**/*.md"].each do |path|; text = File.read(path); text.scan(/\]\(([^)#]+)\)/).each do |match|; link = match.first; next if link =~ %r{\A(?:https?://|mailto:)}; target = File.expand_path(link, File.dirname(path)); abort("MISSING LINK #{path} -> #{link}") unless File.file?(target); end; end'
  printf 'PASS local Markdown link completeness\n'
else
  printf 'SKIP YAML parsing: ruby unavailable\n'
fi

if rg -n 'TODO|TBD|<insert|PLACEHOLDER' SKILL.md references README.md agents eval/checklist.md eval/fixtures >/dev/null; then
  printf 'FAIL unresolved placeholder marker\n'
  failures=$((failures + 1))
else
  printf 'PASS no unresolved placeholder markers\n'
fi

if [[ "$failures" -ne 0 ]]; then
  printf 'FAIL %d structural checks\n' "$failures"
  exit 1
fi
printf 'PASS V2 structural checks\n'
