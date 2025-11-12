# Lecture Transcription Scripts

Quick scripts I threw together to transcribe my ML lectures using whisper.cpp on my M1 MacBook.

## Background

Had 7 lectures (each ~2 hours) recorded on my computer that I needed to transcribe for studying. Didn't want to pay for a transcription service so I used whisper.cpp with the large-v3-turbo model. Worked very well!

Note: large-v3-turbo is probably overkill for this, but I plugged in my laptop and let it run for ~2 hours after class and it was done. If you want it faster small.en is probably good enough. 

## What's Here

Two bash scripts that made my life easier:

1. **transcribe_lectures.sh** - Processes all MP4 files from a USB drive, converts them to WAV, then transcribes to SRT subtitle files
2. **merge_subtitles.sh** - Takes the generated SRT files and merges them back into the MP4 videos

## Setup

You need:

- whisper.cpp installed (https://github.com/ggerganov/whisper.cpp)
- ffmpeg (`brew install ffmpeg` on Mac)
- The large-v3-turbo model downloaded

## Usage

First script (run from whisper.cpp directory):

```bash
chmod +x transcribe_lectures.sh
./transcribe_lectures.sh
```

Make sure to update `USB_PATH` in the script to match your USB drive name!

Second script (run in folder with your videos):

```bash
chmod +x merge_subtitles.sh
./merge_subtitles.sh
```

## Notes

- The transcribe script saves everything directly to the USB to save space on my Mac
- WAV files get deleted automatically after transcription
- Used `-t 4` for 4 threads, adjust based on your CPU
- SRT files come out as `filename.wav.srt` (yeah it's a bit redundant but whatever)
- Merged videos get `_merged.mp4` suffix

## Results

Took about 3 hours total to process all 7 lectures on my M1 MacBook Air. Accuracy was solid - maybe 90-95%? More than enogh for notes. 

## License

Do whatever
