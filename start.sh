#!/bin/sh

set -e

echo "Starting backend..."
cd /app/backend
npm start > /tmp/backend.log 2>&1 &
BACKEND_PID=$!
echo "Backend PID: $BACKEND_PID"

echo "Starting frontend..."
cd /app/edusync-next
npm start > /tmp/frontend.log 2>&1 &
FRONTEND_PID=$!
echo "Frontend PID: $FRONTEND_PID"

# Give services time to start
sleep 5

echo "Starting NGINX..."
nginx -g 'daemon off;'
