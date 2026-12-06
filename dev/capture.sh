#!/bin/bash
# Take README screenshots with the full 4D application.
#
# 4D must run WITHOUT --headless and without tool4d: only the GUI build has the
# form rendering and screenshot machinery (FORM SCREENSHOT). The chain shipped
# in Project/Sources/Methods is the one from the 4dcli skill:
#   dialog_screenshot_with_data  --user-param "FormName:Page:lang:factory:path"
#     -> goto_page_then_screenshot (one requeue so the page change is rendered)
#       -> screenshot_and_accept   (FORM SCREENSHOT, WRITE PICTURE FILE, ACCEPT, QUIT 4D)
#
# Usage: ./dev/capture.sh [output-dir]
set -uo pipefail
cd "$(dirname "$0")/.."

OUT=${1:-output/caps}
FOURD=${FOURD:-"/Applications/4D 21.2 LTS (100695)/4D.app/Contents/MacOS/4D"}
PROJECT="$PWD/Project/FMP_ConstructionWorker.4DProject"
DATA="$PWD/Project/Data/FMP_ConstructionWorker.4DD"

mkdir -p "$OUT"

# A force-killed 4D leaves the project locked and the next launch comes up in
# design mode with a modal dialog, which blocks the screenshot run forever.
# Kill by project path only -- "MacOS/4D" would match every 4D instance on a
# shared desktop.
pkill -9 -f "FMP_ConstructionWorker.4DProject" 2>/dev/null
sleep 1

for FORM in WorkerList SiteList WorkerDetail SiteDetail Roster Settings About; do
	LOW=$(echo "$FORM" | tr 'A-Z' 'a-z')
	timeout 60 script -q /dev/null "$FOURD" \
		--project="$PROJECT" --data="$DATA" \
		--skip-onstartup \
		--startup-method=dialog_screenshot_with_data \
		--user-param "$FORM:1::capture_factory:$PWD/$OUT/$LOW.png" >/dev/null 2>&1
	echo "$LOW -> $OUT/$LOW.png (rc=$?)"
done

ls -l "$OUT"
