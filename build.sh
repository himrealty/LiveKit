#!/bin/bash
set -e

mkdir -p dist
cp index.html dist/index.html

# Replace placeholders with actual Netlify env vars
sed -i "s|__EDGE_URL__|${LIVEKIT_EDGE_URL}|g"  dist/index.html
sed -i "s|__ANON_KEY__|${SUPABASE_ANON_KEY}|g" dist/index.html

# Bridge (optional — skip if not using)
sed -i "s|__BRIDGE_EDGE_URL__|${BRIDGE_EDGE_URL:-}|g" dist/index.html
sed -i "s|__BRIDGE_ANON_KEY__|${BRIDGE_ANON_KEY:-}|g" dist/index.html

echo "Build complete ✓"
