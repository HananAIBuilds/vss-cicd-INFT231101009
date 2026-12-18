#!/bin/bash

echo "Starting automated application test..."

python3 app.py &
APP_PID=$!

sleep 2

RESPONSE=$(curl -s http://localhost:8080)

if [[ "$RESPONSE" == "CI/CD Pipeline Live - Verified by INFT231101009" ]]; then
    echo "TEST PASSED: Application is working correctly."
    kill $APP_PID
    exit 0
else
    echo "TEST FAILED: Unexpected response."
    echo "Response: $RESPONSE"
    kill $APP_PID
    exit 1
fi
