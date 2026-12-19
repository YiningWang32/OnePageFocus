#!/bin/sh
set -eu
cd "$(dirname "$0")"
app="../一页专注.app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
swiftc -O main.swift -o "$app/Contents/MacOS/ChatFocus"
cp Info.plist "$app/Contents/"
cp Focus.applescript OnePageFocus.icns "$app/Contents/Resources/"
codesign --force --sign - "$app"
codesign --verify --strict "$app"
