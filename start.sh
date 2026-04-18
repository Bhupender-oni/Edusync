#!/bin/sh

echo "Starting backend..."
cd /app/backend
npm start &
BACKEND_PID=$!
echo "Backend PID: $BACKEND_PID"

sleep 3

echo "Starting frontend..."
cd /app/edusync-next
npm start &
FRONTEND_PID=$!
echo "Frontend PID: $FRONTEND_PID"

sleep 3

echo "Starting NGINX..."
nginx -g 'daemon off;'
