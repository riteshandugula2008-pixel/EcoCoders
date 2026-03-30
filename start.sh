#!/bin/bash
echo ""
echo " PriceCompare - Starting server..."
echo ""

cd "$(dirname "$0")"

if ! command -v node &> /dev/null; then
    echo " ERROR: Node.js not found. Download from https://nodejs.org"
    exit 1
fi

if [ ! -d "node_modules" ]; then
    echo " Installing dependencies..."
    npm install
fi

echo " Opening http://localhost:3000 in browser..."
# Open browser after 1.5 second delay so server starts first
(sleep 1.5 && (xdg-open http://localhost:3000 || open http://localhost:3000)) &

node server.js
