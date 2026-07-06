import json
from pathlib import Path

REPORT_PATH = Path("/app/report.json")


def test_report_exists():
    """Verifies criterion 1: the report exists at /app/report.json."""
    assert REPORT_PATH.exists(), "no report.json found"


def test_report_has_expected_schema():
    """Verifies criterion 2: the report is a JSON object with the expected keys."""
    payload = json.loads(REPORT_PATH.read_text())
    assert set(payload.keys()) == {"total_requests", "unique_ips", "top_path"}


def test_report_has_expected_values():
    """Verifies criterion 3: the report contains the expected counts and top path."""
    payload = json.loads(REPORT_PATH.read_text())
    assert payload["total_requests"] == 6
    assert payload["unique_ips"] == 3
    assert payload["top_path"] == "/index.html"
