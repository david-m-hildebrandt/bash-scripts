#!/bin/bash
# copy_and_rename.sh
# Usage: ./copy_and_rename.sh /source/dir /destination/dir

# C:/Users/david/Pictures/0-2009/2009_06_20
# C:/Users/david/Pictures/0-2009/2009_06_20

# ./copy_and_rename_all.sh  "C:/Users/david/Pictures/0-2009/2009_07_28_Mexico" "C:/Users/david/Pictures/Christmas_Photos"
# ./copy_and_rename_all.sh  "C:/Users/david/Pictures/0-2009" "C:/Users/david/Pictures/Christmas_Photos/0-2009"
# ./copy_and_rename.sh  "C:/Users/david/Pictures/0-2009/2009_07_28_Mexico" "C:/Users/david/Pictures/Christmas_Photos"


# ./copy_and_rename.sh  "C:/Users/david/Pictures/0-2009/" "C:/Users/david/Pictures/Christmas Photos/2009_06_20"
# ./copy_and_rename.sh  "C:/Users/david/Pictures/0-2009/" "C:/Users/david/Pictures/Christmas Photos/2009_06_20"

# Exit immediately if a command exits with a non-zero status
set -e

# --- Input validation ---
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <source_directory> <destination_directory>"
    exit 1
fi

SRC_DIR="$1"
DEST_DIR="$2"

# Check if source directory exists
if [ ! -d "$SRC_DIR" ]; then
    echo "Error: Source directory does not exist: [$SRC_DIR]"
    exit 1
else
    echo "Source directory exists: [$SRC_DIR]"	
fi

# Check if destination directory exists
if [ ! -d "$DEST_DIR" ]; then
    echo "Error: Destination directory does not exist: [$DEST_DIR]"
    exit 1
else
    echo "Destination directory exists: [$DEST_DIR]"	
	new_dir="$(basename $SRC_DIR)"
	new_destination_dir="$DEST_DIR/$new_dir"
	echo "Creating ${new_destination_dir}"
	# Create destination directory if it doesn't exist
	mkdir -p "$new_destination_dir"
fi

# --- Copy and rename files ---
counter=1
shopt -s nullglob  # Avoid errors if no files match

for dir in "$SRC_DIR"/*; do
	echo $dir
    if [ -d "$dir" ]; then
	
		echo "===================================================================="
	
		echo "SRC_DIR: "             $SRC_DIR
		echo "new_destination_dir: " $new_destination_dir
		echo "dir: "                 $dir
		
		./copy_and_rename.sh $dir $new_destination_dir
		
		echo ""

    fi
done

echo "All files copied and renamed successfully."
