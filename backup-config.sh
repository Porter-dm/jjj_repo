#!/bin/bash

# Script to copy personal configuration files and bin directory
# Run this on your old MacOS laptop

# Create timestamped backup directory
BACKUP_DIR="$HOME/mac-migration-backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BACKUP_DIR"

echo "Creating backup in: $BACKUP_DIR"

# Copy ~/bin directory if it exists
if [ -d "$HOME/bin" ]; then
    echo "Copying ~/bin directory..."
    cp -r "$HOME/bin" "$BACKUP_DIR/"
fi

# Common configuration files and directories
CONFIG_ITEMS=(
    ".bashrc"
    ".bash_profile"
    ".zshrc"
    ".zprofile"
    ".profile"
    ".gitconfig"
    ".gitignore_global"
    ".ssh"
    ".vimrc"
    ".vim"
    ".config"
    ".aws"
    ".docker"
    ".npmrc"
    ".pypirc"
    ".gemrc"
    ".curlrc"
    ".wgetrc"
    ".tmux.conf"
    "Library/Preferences/com.googlecode.iterm2.plist"
    "Library/Application Support/iTerm2"
    "Library/Application Support/Code/User/settings.json"
    "Library/Application Support/Code/User/keybindings.json"
    "Library/Application Support/Code/User/snippets"
    "Library/Application Support/Google/Chrome/Default/Preferences"
    "Library/Application Support/Google/Chrome/Default/Bookmarks"
)

# Copy each item if it exists
for item in "${CONFIG_ITEMS[@]}"; do
    if [ -e "$HOME/$item" ]; then
        echo "Copying $item..."
        cp -r "$HOME/$item" "$BACKUP_DIR/"
    fi
done

# Handle Firefox profiles with wildcard expansion
if [ -d "$HOME/Library/Application Support/Firefox/Profiles" ]; then
    for profile in "$HOME/Library/Application Support/Firefox/Profiles"/*; do
        if [ -d "$profile" ]; then
            profile_name=$(basename "$profile")
            if [ -f "$profile/prefs.js" ]; then
                echo "Copying Firefox profile $profile_name/prefs.js..."
                mkdir -p "$BACKUP_DIR/Library/Application Support/Firefox/Profiles/$profile_name"
                cp "$profile/prefs.js" "$BACKUP_DIR/Library/Application Support/Firefox/Profiles/$profile_name/"
            fi
            if [ -f "$profile/places.sqlite" ]; then
                echo "Copying Firefox profile $profile_name/places.sqlite..."
                mkdir -p "$BACKUP_DIR/Library/Application Support/Firefox/Profiles/$profile_name"
                cp "$profile/places.sqlite" "$BACKUP_DIR/Library/Application Support/Firefox/Profiles/$profile_name/"
            fi
        fi
    done
fi

echo ""
echo "Backup complete!"
echo "Location: $BACKUP_DIR"
echo ""
echo "To transfer to your new laptop:"
echo "1. Copy the entire backup directory to your new laptop"
echo "2. Review each file before restoring"
echo "3. Copy items selectively: cp -r $BACKUP_DIR/.bashrc ~/"
