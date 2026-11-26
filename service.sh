#!/system/bin/sh
MODDIR=${0%/*}

# Ensure scripts in /data/local/tmp are synced and executable
if [ -f "$MODDIR/folder/files/vt.sh" ]; then
    if [ ! -f /data/local/tmp/vt.sh ]; then
        cp -f "$MODDIR/folder/files/vt.sh" /data/local/tmp/vt.sh
    fi
    chmod 777 /data/local/tmp/vt.sh
fi

for sh_file in "$MODDIR/folder/files"/*.sh; do
    if [ -f "$sh_file" ]; then
        fname="$(basename "$sh_file")"
        if [ ! -f "/data/local/tmp/$fname" ]; then
            cp -f "$sh_file" "/data/local/tmp/$fname"
        fi
        chmod 777 "/data/local/tmp/$fname"
    fi
done

# Ensure folders in /data/adb/ exist
for dir in "$MODDIR/folder/files"/*; do
    if [ -d "$dir" ]; then
        dname="$(basename "$dir")"
        if [ ! -d "/data/adb/$dname" ]; then
            cp -rf "$dir" "/data/adb/"
            chmod -R 755 "/data/adb/$dname"
        fi
    fi
done
