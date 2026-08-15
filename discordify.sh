#! /bin/bash

inputFile=$1
outputFile=$(echo $inputFile | sed -e 's/\(.*\)\./\1_discordify\./')
duration=$(ffprobe -i $inputFile -show_entries format=duration -v quiet -of csv="p=0")
bitrate=$(echo "(20 * 8388.608 / $duration) - 256" | bc -l | sed -e 's/\([0-9]*\).*/\1k/')

ffmpeg -y -i $inputFile -c:v libx264 -b:v $bitrate -pass 1 -vsync cfr -f null /dev/null && \
ffmpeg -i $inputFile -map_metadata -1 -c:v libx264 -b:v $bitrate -pass 2 -c:a aac -b:a 128k $outputFile
