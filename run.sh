#!/usr/bin/env bash
# Player sandbox launcher.  Usage:  ./run.sh [PORT]   (default 8001)
set -e
PORT="${1:-8001}"
cd "$(dirname "$0")/prototypes"
echo "Player sandbox on http://localhost:$PORT  — open Game Link, pick your team + gamemaster host."
exec python3 hub.py --port "$PORT"
