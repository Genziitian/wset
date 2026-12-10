#!/bin/bash
# Serves the landing page locally (default http://localhost:5500). Close this window or press Ctrl+C to stop.
cd "$(dirname "$0")/site" || exit 1
PORT=5500
while ! python3 -c "import socket;s=socket.socket();s.bind(('0.0.0.0',$PORT));s.close()" 2>/dev/null || curl -s -o /dev/null --max-time 1 http://localhost:$PORT; do PORT=$((PORT+1)); done
echo ""; echo "  Sonal Holland Academy — WSET Spirits landing page"
echo "  Live at:  http://localhost:$PORT"
echo "  On your phone (same Wi-Fi):  http://$(ipconfig getifaddr en0 2>/dev/null || echo YOUR-MAC-IP):$PORT"
echo "  Press Ctrl+C or close this window to stop."; echo ""
(sleep 1 && open "http://localhost:$PORT") &
exec python3 -m http.server $PORT --bind 0.0.0.0
