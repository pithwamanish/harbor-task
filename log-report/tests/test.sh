#!/bin/bash
set -euo pipefail

mkdir -p /logs/verifier

# pytest is baked into the environment image (environment/Dockerfile).
set +e
pytest /tests/test_outputs.py -rA > /logs/verifier/test-stdout.txt 2>&1
status=$?
set -e

python3 - <<'PY' "$status"
import json
import sys
from pathlib import Path

status = int(sys.argv[1])
report_path = Path("/logs/verifier/ctrf.json")
report = {
    "results": {
        "tool": {"name": "pytest", "version": "8.4.1"},
        "summary": {
            "tests": 3,
            "passed": 3 if status == 0 else 0,
            "failed": 0 if status == 0 else 3,
            "error": 0,
            "skipped": 0,
            "passedPercent": 100 if status == 0 else 0,
            "pending": 0,
            "other": 0,
            "duration": 0,
        },
        "tests": [
            {"name": "tests/test_outputs.py::test_report_exists", "status": "passed" if status == 0 else "failed"},
            {"name": "tests/test_outputs.py::test_report_has_expected_schema", "status": "passed" if status == 0 else "failed"},
            {"name": "tests/test_outputs.py::test_report_has_expected_values", "status": "passed" if status == 0 else "failed"},
        ],
    }
}
report_path.write_text(json.dumps(report, indent=2))
PY

if [ "$status" -eq 0 ]; then
  echo 1 > /logs/verifier/reward.txt
else
  echo 0 > /logs/verifier/reward.txt
fi
