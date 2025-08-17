#!/bin/bash

# Use fzf to select a directory
selected_dir=$(find ~/ -mindepth 1 -maxdepth 2 -type d | fzf)

# Check if a directory was selected
if [ -n "$selected_dir" ]; then
    # Change to the selected directory
    cd "$selected_dir" || exit
    echo "Changed directory to: $selected_dir"
else
    echo "No directory selected."
fi
