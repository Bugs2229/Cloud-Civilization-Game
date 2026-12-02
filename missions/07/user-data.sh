#!/bin/bash
set -euxo pipefail
dnf install -y httpd postgresql15
cat > /var/www/html/index.html <<'HTML'
<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width">
<title>Welcome to Asteria</title><style>body{font:20px system-ui;background:#102b3b;color:#d6eee5;padding:8vw}h1{color:#a8e4c6}</style>
<h1>Welcome to Asteria</h1><p>Our cloud civilization is online.</p><p>This is a disposable learning service.</p></html>
HTML
systemctl enable --now httpd
systemctl enable --now amazon-ssm-agent
