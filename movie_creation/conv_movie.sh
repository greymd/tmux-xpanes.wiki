#!/bin/bash
set -e
rm -f out/*.png
ffmpeg -i in.mov -an -r 6 out/%05d.png
# ls out | xargs -n 1 -I@ -P 4 convert -crop 1440x850+0+50 out/@ out2/@
find out -type f -name '*.png' | xargs -P4 -I@ mogrify -resize 640 @
convert out/*.png movie.gif
