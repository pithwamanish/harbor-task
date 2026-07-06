There is an Apache-style access log at /app/access.log. Parse it and write a single JSON report to /app/report.json.

1. Write the report to /app/report.json.
2. The report must be a JSON object with exactly the keys total_requests, unique_ips, and top_path.
3. The values must be total_requests = 6, unique_ips = 3, and top_path = "/index.html".
