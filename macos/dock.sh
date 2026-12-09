#!/bin/sh

# Rebuild the Dock. Apps that aren't installed are skipped instead of leaving a broken entry.

is-executable dockutil || brew install dockutil

if is-executable dockutil; then
  add_app() {
    if [ -e "$1" ]; then
      dockutil --no-restart --add "$1"
    else
      echo "Skipping $1 (not installed)"
    fi
  }

  dockutil --no-restart --remove all
  add_app "/System/Applications/App Store.app"
  add_app "/System/Applications/Apps.app"
  add_app "/Applications/Safari.app"
  add_app "/Applications/Microsoft Edge.app"
  add_app "/Applications/Spark Desktop.app"
  add_app "/System/Applications/Messages.app"
  add_app "/System/Applications/Photos.app"
  add_app "/System/Applications/FaceTime.app"
  add_app "/System/Applications/Calendar.app"
  add_app "/System/Applications/Reminders.app"
  add_app "/System/Applications/Notes.app"
  add_app "/System/Applications/TV.app"
  add_app "/Applications/Slack.app"
  add_app "/Applications/Visual Studio Code - Insiders.app"
  add_app "/Applications/GitHub Copilot.app"
  add_app "/Applications/ChatGPT.app"
  add_app "/Applications/iTerm.app"
  add_app "/System/Applications/Siri AI.app"
  add_app "/System/Applications/System Settings.app"
  add_app "/System/Library/CoreServices/Applications/Feedback Assistant.app"

  unset -f add_app
  killall Dock
else
  echo "dockutil is not available; leaving the Dock unchanged."
  false
fi
