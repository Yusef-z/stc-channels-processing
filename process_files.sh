#!/bin/bash

# Script to process files in src/files/input
# Creates directories in src/files/images and empty JSON files in src/files/chunks

# Set the base directory
BASE_DIR="/Users/yusef-z/development/bab/stc-channels-processing/src/files"
INPUT_DIR="$BASE_DIR/input"
IMAGES_DIR="$BASE_DIR/images"
CHUNKS_DIR="$BASE_DIR/chunks"

# Check if input directory exists
if [ ! -d "$INPUT_DIR" ]; then
    echo "Error: Input directory $INPUT_DIR does not exist"
    exit 1
fi

# Create images and chunks directories if they don't exist
mkdir -p "$IMAGES_DIR"
mkdir -p "$CHUNKS_DIR"

echo "Processing files in $INPUT_DIR..."
echo "=================================="

# Process each file in the input directory
for file in "$INPUT_DIR"/*; do
    # Skip if it's a directory
    if [ -d "$file" ]; then
        continue
    fi
    
    # Get the filename without path
    filename=$(basename "$file")
    
    # Get filename without extension
    name_without_ext="${filename%.*}"
    
    # Create directory name (same as filename without extension)
    dir_name="$name_without_ext"
    
    # Create JSON filename
    json_filename="${name_without_ext}.json"
    
    echo "Processing: $filename"
    
    # Create directory in images if it doesn't exist
    if [ ! -d "$IMAGES_DIR/$dir_name" ]; then
        mkdir -p "$IMAGES_DIR/$dir_name"
        echo "  ✓ Created directory: $IMAGES_DIR/$dir_name"
    else
        echo "  ⏭️  Directory already exists: $IMAGES_DIR/$dir_name"
    fi
    
    # Create JSON file in chunks if it doesn't exist
    if [ ! -f "$CHUNKS_DIR/$json_filename" ]; then
        touch "$CHUNKS_DIR/$json_filename"
        echo "  ✓ Created JSON file: $CHUNKS_DIR/$json_filename"
    else
        echo "  ⏭️  JSON file already exists: $CHUNKS_DIR/$json_filename"
    fi
    
    echo ""
done

echo "=================================="
echo "Processing complete!"
