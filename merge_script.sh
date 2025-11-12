#!/bin/bash

echo "Merging subtitles into videos..."
echo "Current directory: $(pwd)"
echo ""

for video in *.mp4; do
    # Skip if no mp4 files found or if it's already a merged file
    if [[ "$video" == "*.mp4" ]] || [[ "$video" == *"_merged.mp4" ]]; then
        continue
    fi
    
    base_name="${video%.mp4}"
    subtitle="${base_name}.wav.srt"
    
    echo "Checking: $video"
    
    if [ -f "$subtitle" ]; then
        output="${base_name}_merged.mp4"
        echo "  → Found subtitle, merging..."
        
        # -c copy = copy streams without re-encoding (fast!)
        # -c:s mov_text = encode subtitle as mov_text format for MP4
        ffmpeg -i "$video" -i "$subtitle" -c copy -c:s mov_text "$output" -y
        
        if [ $? -eq 0 ]; then
            echo "  ✓ Created: $output"
        else
            echo "  ✗ Failed to create: $output"
        fi
    else
        echo "  ✗ No subtitle file found (${subtitle})"
    fi
    echo ""
done

echo "Done! Merged files have '_merged.mp4' at the end"