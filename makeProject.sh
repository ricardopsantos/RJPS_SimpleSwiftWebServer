#!/bin/bash

APP_NAME="SimpleWebServer"
PID_FILE=".server.pid"

clear

trap 'echo "🛑 Caught interrupt. Stopping server."; kill $(cat $PID_FILE); rm -f $PID_FILE; exit' INT

# Kill previous process if running
if [ -f "$PID_FILE" ]; then
    PID=$(cat "$PID_FILE")
    if ps -p "$PID" > /dev/null; then
        echo "🛑 Stopping existing server (PID $PID)..."
        kill "$PID"
        sleep 1
    fi
    rm "$PID_FILE"
fi

# Resolve and build
echo "🔧 Resolving dependencies..."
swift package resolve

echo "🚀 Starting server..."
swift run "$APP_NAME" &

# Store new PID
NEW_PID=$!
echo "$NEW_PID" > "$PID_FILE"
echo "✅ Server started with PID $NEW_PID"
