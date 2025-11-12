#!/bin/bash

# Update this to your USB drive name
USB_PATH="/Volumes/YOUR_USB_NAME"

# Check if USB is actually mounted
if [ ! -d "$USB_PATH" ]; then
    echo "ERROR: Can't find USB at $USB_PATH"
    echo "Available drives:"
    ls -la /Volumes/
    exit 1
fi

echo "=========================================="
echo "Processing lectures from: $USB_PATH"
echo "Model: Large-v3-turbo"
echo "=========================================="

# Loop through all MP4s on the USB
for file in "$USB_PATH"/*.mp4; do
    if [[ -f "$file" ]]; then
        filename=$(basename "$file" .mp4)
        wav_file="$USB_PATH/${filename}.wav"
        
        echo ""
        echo "Working on: $filename.mp4"
        
        # Convert to WAV first (whisper needs 16kHz mono)
        echo "Converting to WAV..."
        ffmpeg -i "$file" -ar 16000 -ac 1 -c:a pcm_s16le "$wav_file" -y
        
        if [ $? -ne 0 ]; then
            echo "ERROR: Conversion failed for $file"
            continue
        fi
        
        # Run whisper transcription
        # -osrt = output SRT format
        # -pp = print progress
        # -t 4 = use 4 threads (adjust for your CPU)
        echo "Transcribing... (this takes a while)"
        ./build/bin/whisper-cli -m models/ggml-large-v3-turbo.bin -f "$wav_file" -osrt -pp -t 4
        
        # Clean up the WAV to save space
        rm -f "$wav_file"
        
        echo "Done! Created: ${filename}.wav.srt"
    fi
done

echo ""
echo "=========================================="
echo "All done! Check your USB for .srt files"
echo "=========================================="