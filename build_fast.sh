#!/bin/bash
BASE="/home/ubuntu/projects/gestionzen-help-videos"
TTS="$BASE/tts/speed"
SLIDES="$BASE/slides"
OUT="$BASE/crear-comunidad.mp4"
TMPDIR="$BASE/tmp_build"

mkdir -p "$TMPDIR"

echo "🎬 GestiónZen Help - Crear Comunidad (1.35x)"

make_scene() {
    local name="$1" img="$2" tts="$3" dur="$4"
    local fade_end=$(awk "BEGIN {printf \"%.2f\", $dur-0.3}")
    
    ffmpeg -y -loop 1 -i "$img" -i "$tts" \
           -filter_complex "[0:v]scale=1920:1080:force_original_aspect_ratio=increase,crop=1920:1080,fade=t=in:st=0:d=0.3,fade=t=out:st=${fade_end}:d=0.3[v]" \
           -map "[v]" -map 1:a \
           -c:v libx264 -preset ultrafast -crf 28 \
           -c:a aac -b:a 128k \
           -t "$dur" -shortest \
           "$TMPDIR/${name}.mp4" 2>/dev/null
    echo "  ✅ $name (${dur}s)"
}

make_scene "01-intro"   "$SLIDES/01-title.png"            "$TTS/tts-01-intro.mp3"    4.06
make_scene "02-sidebar" "$BASE/scene2-comunidades.png"    "$TTS/tts-02-sidebar.mp3"  3.24
make_scene "03-nueva"   "$BASE/scene3-nueva.png"          "$TTS/tts-03-nueva.mp3"    2.76
make_scene "04-form"    "$BASE/scene4-form.png"           "$TTS/tts-04-form.mp3"     4.10
make_scene "05-guardar" "$SLIDES/05-confirmacion.png"     "$TTS/tts-05-guardar.mp3"  4.66

> "$TMPDIR/concat.txt"
for seg in 01-intro 02-sidebar 03-nueva 04-form 05-guardar; do
    echo "file '$TMPDIR/${seg}.mp4'" >> "$TMPDIR/concat.txt"
done

ffmpeg -y -f concat -safe 0 -i "$TMPDIR/concat.txt" \
       -c:v libx264 -preset ultrafast -crf 28 \
       -c:a aac -b:a 128k \
       -pix_fmt yuv420p "$OUT" 2>/dev/null

echo ""
echo "✅ Video listo: $OUT"
ffmpeg -i "$OUT" 2>&1 | grep Duration
rm -rf "$TMPDIR"
