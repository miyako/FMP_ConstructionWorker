#!/bin/bash
# Run every quality gate the project has, in the order that fails fastest.
#
#   1. tool4d-lsp-stdio validate   -- every .4dm, 0 diagnostics expected
#   2. catalog DTD                 -- Project/Sources/catalog.4DCatalog
#   3. form schema                 -- every .4DForm against the 4D Form schema
#   4. check_object_methods.py     -- ObjectMethods/*.4dm all wired
#   5. test_all                    -- behavioural acceptance test
#
# Usage: ./dev/check.sh [--no-test]
set -uo pipefail
cd "$(dirname "$0")/.."

status=0

note() { printf '\n\033[1m== %s\033[0m\n' "$*"; }
fail() { printf 'FAIL: %s\n' "$*"; status=1; }
skip() { printf 'SKIP: %s\n' "$*"; }
have() { [ -x "$1" ]; }

note "1. 4D language validation"
if ! have ./tools/4dlsp/tool4d-lsp-stdio; then
	skip "./tools/4dlsp/tool4d-lsp-stdio is missing"
else
	out=$(timeout 300 script -q /dev/null ./tools/4dlsp/tool4d-lsp-stdio validate \
		$(find Project/Sources -name "*.4dm" | sort) \
		--project "$PWD/Project/FMP_ConstructionWorker.4DProject" 2>&1 | tr -d '\004')
	count=$(printf '%s\n' "$out" | grep -cE "error|warning")
	if [ "$count" -eq 0 ]; then echo "0 diagnostics"; else printf '%s\n' "$out" | grep -E "error|warning" | head -20; fail "$count diagnostics"; fi
fi

note "2. catalog DTD"
if ! have ./tools/4dcatalog/xmllint; then
	skip "./tools/4dcatalog/xmllint is missing"
elif ./tools/4dcatalog/xmllint --noout --nonet --dtdvalid ".agents/schemas/4dcatalog/base.dtd" Project/Sources/catalog.4DCatalog 2>/dev/null; then
	echo "catalog ok"
else
	fail "catalog"
fi

note "3. form schema"
if ! have ./tools/4dform/boon; then
	skip "./tools/4dform/boon is missing"
fi
for f in Project/Sources/Forms/*/form.4DForm; do
	have ./tools/4dform/boon || break
	if ./tools/4dform/boon ".agents/schemas/4dform/formsSchema.json" "$f" >/dev/null 2>&1; then
		echo "ok $(basename "$(dirname "$f")")"
	else
		fail "$f"
	fi
done

note "4. object methods wired"
python3 dev/check_object_methods.py Project/Sources/Forms || fail "object methods"

if [ "${1:-}" != "--no-test" ]; then
	note "5. acceptance test"
	out=$(./dev/run4d.sh test_all 2>&1 | tr -d '\004')
	summary=$(printf '%s\n' "$out" | grep -o "SUMMARY.*")
	echo "${summary:-no summary line}"
	printf '%s\n' "$out" | grep -o "FAIL [^(]*([^)]*)" || true
	case "$summary" in
		*"fail=0") ;;
		*) fail "acceptance test" ;;
	esac
fi

note "result"
if [ "$status" -eq 0 ]; then echo "all gates passed"; else echo "some gates failed"; fi
exit "$status"
