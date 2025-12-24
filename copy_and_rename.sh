#!/bin/bash
# copy_and_rename.sh
# Usage: ./copy_and_rename.sh /source/dir /destination/dir

# C:/Users/david/Pictures/0-2009/2009_06_20
# C:/Users/david/Pictures/0-2009/2009_06_20


# ./copy_and_rename.sh  "C:/Users/david/Pictures/0-2009/2009_06_20" "C:/Users/david/Pictures/Christmas Photos/2009_06_20"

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

for file in "$SRC_DIR"/*; do
    if [ -f "$file" ]; then
	
		file_name=$(basename ${file})
	
		echo "file_name: ${file_name}"
	
		file_path="$file"

		# Get parent directory
		parent_dir=$(dirname "$file_path")
		parent_name=$(basename $(dirname "$file_path"))

		# Display the parent directory
		echo "Parent directory: [$parent_dir]"	
		echo "Parent name: [$parent_name]"	
		
		year=`echo $parent_name | cut -d'_' -f1`
		month=`echo $parent_name | cut -d'_' -f2`
		day=`echo $parent_name | cut -d'_' -f3`
		
		date=${year}${month}${day}
		# `echo $parent_name | cut -d'_'  "${string//[!0-9]/}"
		echo "date: [$date]"
		
		new_file_name="${date}_${file_name}"
		echo "new_file_name: [$new_file_name]"
	
		# new_destination_dir="$DEST_DIR/$parent_name"
		
		echo "new_destination_dir: [$new_destination_dir]"
		
		new_file_path="${new_destination_dir}/${new_file_name}"

		echo "new_file_path: [$new_file_path]"
	
        # Extract file extension (if any)
        # ext="${file##*.}"
        # base="file_$counter"
        
        # If file has an extension, append it
        # if [ "$ext" != "$file" ]; then
        #    new_name="$base.$ext"
        #else
        #    new_name="$base"
        #fi
        
        # Copy file to destination with new name
#        cp -n "$file" "$DEST_DIR/$new_name"

         cp -n "$file_path" "$new_file_path"
        
        #echo "Copied: $file -> $DEST_DIR/$new_name"
        echo "Copied: $file_path -> $new_file_path"
		
		echo ""
        #((counter++))
    fi
done

echo "All files copied and renamed successfully."
