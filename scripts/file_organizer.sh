#!/bin/bash
# file_organizer.sh
# Organizes files in a directory into sub-folders based on their extension.
#
# Usage: ./file_organizer.sh <target_directory>
# Example: ./file_organizer.sh ~/Downloads

TARGET_DIR="$1"

if [ -z "$TARGET_DIR" ]; then
    echo "Usage: $0 <target_directory>"
    exit 1
fi

if [ ! -d "$TARGET_DIR" ]; then
    echo "Error: '$TARGET_DIR' is not a valid directory."
    exit 1
fi

cd "$TARGET_DIR" || exit 1

echo "Organizing files in: $TARGET_DIR"

for file in *; do
    [ -f "$file" ] || continue

    extension="${file##*.}"

    if [ "$extension" == "$file" ]; then
        folder="no_extension"
    else
        folder="${extension,,}_files"
    fi

    mkdir -p "$folder"
    mv "$file" "$folder/"
    echo "Moved: $file -> $folder/"
done

echo "Done organizing '$TARGET_DIR'."
