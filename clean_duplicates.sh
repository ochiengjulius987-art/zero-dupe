#!/bin/bash

# Only scan your standard personal user folders
TARGET_DIRS=(
    "$HOME/Desktop"
    "$HOME/Documents"
    "$HOME/Downloads"
    "$HOME/Music"
    "$HOME/Pictures"
    "$HOME/Videos"
)

# Scan and immediately delete duplicate copies (keeps the first copy found)
fdupes -r -d -N "${TARGET_DIRS[@]}"
