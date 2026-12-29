#!/usr/bin/env bash
pkill -f "flutter_tools.snapshot run" || true
pkill -f "flutter run" || true
pkill -f "web-server" || true
echo stopped
