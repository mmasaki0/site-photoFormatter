echo running file formatter...
counter=0
for file in assets/photography/*; do
    make=$(exiftool -make -s3 "$file")
    time=$(exiftool -DateTimeOriginal -s3 "$file")

    if [[ $make != "" ]]; then
        newfile="${time//:/-}"
        newfile="assets/photography/${newfile// /-}.jpg"
        mv $file $newfile

        magick "$newfile" -resize 1500x1500 "$newfile"
        exiftool -all= -tagsfromfile @ -DateTimeOriginal -ColorSpaceTags -overwrite_original "$newfile"
        (( counter++ ))
    fi
done
echo $counter files\(s\) changed.

echo running list updater...
python assets/photoGalleryListUpdater.py

echo completed.