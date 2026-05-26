#!/bin/bash
#Make sure to have a txt of URLs to download stored in ~/cleaned_playlist.txt, or change the path below:
#Make sure to have a txt ready to recieve any failed URLs in ~/failed.txt, or change the path below:
#This scripts depends from: https://github.com/nathom/streamrip
#I will not be responsible for how you use streamrip or this script. By using streamrip or this script, you agree to the terms and conditions of the Qobuz, Tidal, and Deezer APIs.

PLAYLIST="$HOME/cleaned_playlist.txt"
FAILED_LOG="$HOME/failed.txt"
if [ ! -f "$PLAYLIST" ]; then
    echo "Error: $PLAYLIST not found!"
    exit 1
fi
echo "Starting script!"
echo "Remaining tracks to process: $(wc -l < "$PLAYLIST")"
while [ -s "$PLAYLIST" ]; do
    url=$(head -n 1 "$PLAYLIST")
    if [ -z "$url" ]; then
        sed -i '1d' "$PLAYLIST"
        continue
    fi
    echo "----------------------------------------"
    echo "Processing: $url"
    rip url "$url"
    if [ $? -eq 0 ]; then
        echo "✅ Success! :D"
    else
        echo "❌ Crash detected! Saving to failed.txt D:"
        echo "$url" >> "$FAILED_LOG"
    fi
    sed -i '1d' "$PLAYLIST"
done
echo "All done! Check ~/failed.txt for any casualties."
