#!/usr/bin/env bash

set -euo pipefail
shopt -s nullglob nocaseglob

scale_filter="scale=${SIZE/x/:}:flags=lanczos"
jpeg_quality=2
jpeg_background_colour="white"

convert_jpeg() {
    local input_path="$1"
    local output_path="$2"

    ffmpeg -y \
      -f lavfi \
      -i "color=c=${jpeg_background_colour}:s=${SIZE@L}" \
      -i "$input_path" \
      -filter_complex "[1:v]${scale_filter}[fg];[0:v][fg]overlay=shortest=1:format=auto" \
      -frames:v 1 \
      -q:v $jpeg_quality \
      "${output_path%.jpeg}.jpg"
}

convert_other() {
    local input_path="$1"
    local output_path="$2"

    ffmpeg -y \
      -i "$input_path" \
      -vf "$scale_filter" \
      -frames:v 1 \
      "$output_path"
}

mkdir -p "${EXPORTS_DIRECTORY}/"
for file in "${SOURCE_DIRECTORY%/}"/*.png; do
    output_path="${EXPORTS_DIRECTORY%/}/$(basename "${file%.*}")-${SIZE@L}.${FORMAT@L}"
    echo "Exporting $file to $output_path as ${FORMAT@L} with size ${SIZE@L}"

    case "${FORMAT@L}" in
        jpg|jpeg)
            convert_jpeg "$file" "$output_path"
            ;;
        *)
            convert_other "$file" "$output_path"
            ;;
    esac

    echo "Finished exporting $file to $output_path"
done