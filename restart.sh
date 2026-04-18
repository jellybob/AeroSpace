#!/bin/bash
cd "$(dirname "$0")"

launchctl unload ~/Library/LaunchAgents/com.user.aerospace-debug.plist
launchctl load ~/Library/LaunchAgents/com.user.aerospace-debug.plist
