set -e
for title in acquired_tastes ii_vi qamaq segmentations_fault anura innards tokonoma psilosybil makenomistakes; 
do
    src=img/big_${title}.*

    # https://stackoverflow.com/questions/46539808/imagemagick-get-biggest-square-out-of-image
    if ! wh=$(magick identify -format "%w %h\n" "$src"); then
        echo "$src" >&2
        exit 1
    fi
    read -r w h <<< "$wh"

    n=$w
    [ $h -lt $n ] && n=$h

    magick convert ${src} \
    -gravity center -extent "${n}x${n}" \
    -filter Lanczos \
    -resize 150x -quality 100 img/thumb_${title}.webp
done