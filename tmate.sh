#!/bin/bash

set -e

echo "Updating system..."
sudo apt update -y

echo "Installing tmate..."
sudo apt install -y tmate

echo "Starting tmate session..."
tmate new-session -d

# Wait until tmate is ready
tmate wait tmate-ready

echo ""
echo "=============================="
echo "🔑 TMATE SSH CONNECTION:"
tmate display -p '#{tmate_ssh}'
echo ""
echo "🌐 TMATE WEB CONNECTION:"
tmate display -p '#{tmate_web}'
echo "=============================="
