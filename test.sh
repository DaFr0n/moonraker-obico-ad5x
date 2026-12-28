#!/bin/bash
# Checks a built image before it is published. usage: test.sh IMAGE
set -euo pipefail
IMAGE="$1"; WORK="$(mktemp -d)"
trap 'docker rm -f t-moon >/dev/null 2>&1 || true' EXIT
ok() { echo "[PASS] $*"; }
die() { echo "[FAIL] $*"; docker logs t-moon 2>&1 | tail -40 || true; exit 1; }

docker run --rm --entrypoint /opt/venv/bin/python -w /tmp "$IMAGE" -c '
import pathlib, moonraker_obico, moonraker_obico.app
from moonraker_obico import janus_config_builder as j
d = pathlib.Path(moonraker_obico.__path__[0])
conn = (d / "moonraker_conn.py").read_text(); cam = (d / "webcam_stream.py").read_text()
assert "# ZMOD PATCH: self.ensure_api_key()" in conn and "X-Api-Key: {}" not in conn
assert "bandwidth_throttle = 0.0005" in cam and "bandwidth_throttle = 0.004" not in cam
relay = {"ice_servers": [{"urls": ["turn:192.0.2.1:3478?transport=udp"], "username": "u", "credential": "c"}]}
lines = j.janus_relay_lines(relay)
assert "turn_port = 3478" in lines and "turn_type = \"udp\"" in lines, lines
' || die "the edits are not active"
ok "all edits active, and the server's relay is accepted"

mkdir "$WORK/config" "$WORK/logs"
sed -e 's/YOUR_[A-Z0-9_]*IP/192.0.2.1/; s/YOUR_LINKED_PRINTER_AUTH_TOKEN/token/' moonraker-obico.cfg.example > "$WORK/config/moonraker-obico.cfg"
sudo chown -R 1000:1000 "$WORK/config" "$WORK/logs"
docker run -d --name t-moon -v "$WORK/config:/opt/printer_data/config" -v "$WORK/logs:/opt/printer_data/logs" "$IMAGE" >/dev/null
sleep 15
[ "$(docker inspect -f '{{.State.Running}}' t-moon)" = true ] || die "the container stopped"
sudo test -s "$WORK/logs/moonraker-obico.log" || die "no log file written"
ok "starts, reads its config and writes its log"
