#!/bin/bash

set -e

echo "=== zero-dupe Installer ==="

if ! command -v fdupes &> /dev/null; then
    echo "[*] Installing fdupes..."
    if command -v apt &> /dev/null; then
        sudo apt update && sudo apt install -y fdupes
    elif command -v pacman &> /dev/null; then
        sudo pacman -Sy --noconfirm fdupes
    elif command -v dnf &> /dev/null; then
        sudo dnf install -y fdupes
    elif command -v zypper &> /dev/null; then
        sudo zypper install -y fdupes
    elif command -v apk &> /dev/null; then
        sudo apk add fdupes
    else
        echo "[!] Unsupported package manager. Please install 'fdupes' manually and re-run."
        exit 1
    fi
else
    echo "[✓] fdupes is already installed."
fi

echo "[*] Installing clean_duplicates.sh to $HOME/clean_duplicates.sh..."
cat << 'SCRIPT' > "$HOME/clean_duplicates.sh"
#!/bin/bash

CANDIDATE_DIRS=(
    "$HOME/Desktop"
    "$HOME/Documents"
    "$HOME/Downloads"
    "$HOME/Music"
    "$HOME/Pictures"
    "$HOME/Videos"
)

EXISTING_DIRS=()
for dir in "${CANDIDATE_DIRS[@]}"; do
    if [ -d "$dir" ]; then
        EXISTING_DIRS+=("$dir")
    fi
done

if [ ${#EXISTING_DIRS[@]} -gt 0 ]; then
    fdupes -r -d -N "${EXISTING_DIRS[@]}"
fi
SCRIPT

chmod +x "$HOME/clean_duplicates.sh"

echo "[*] Setting up startup trigger..."
mkdir -p "$HOME/.config/autostart"
cat << 'DESKTOP' > "$HOME/.config/autostart/clean_duplicates.desktop"
[Desktop Entry]
Type=Application
Name=Auto Clean Duplicates
Exec=/bin/bash -c "sleep 15 && $HOME/clean_duplicates.sh"
Hidden=false
NoDisplay=false
X-GNOME-Autostart-enabled=true
Comment=Deletes duplicate files in personal folders at login
DESKTOP

echo "[✓] Installation complete!"
