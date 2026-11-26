SKIPUNZIP=0

ui_print "************************************"
ui_print "*         VtProject Module         *"
ui_print "*    KernelSU / Magisk / APatch    *"
ui_print "************************************"

# 1. Deploy vt.sh (and any .sh in folder/files) to /data/local/tmp with 777 permission
ui_print "- Deploying scripts to /data/local/tmp..."
mkdir -p /data/local/tmp

if [ -f "$MODPATH/folder/files/vt.sh" ]; then
    rm -f /data/local/tmp/vt.sh
    cp -f "$MODPATH/folder/files/vt.sh" /data/local/tmp/vt.sh
    chmod 777 /data/local/tmp/vt.sh
    ui_print "  [✓] /data/local/tmp/vt.sh deployed (chmod 777)"
fi

for sh_file in "$MODPATH/folder/files"/*.sh; do
    if [ -f "$sh_file" ]; then
        fname="$(basename "$sh_file")"
        rm -f "/data/local/tmp/$fname"
        cp -f "$sh_file" "/data/local/tmp/$fname"
        chmod 777 "/data/local/tmp/$fname"
    fi
done

# 2. Deploy directories in folder/files to /data/adb/ with exact same folder name
ui_print "- Deploying configurations to /data/adb/..."
mkdir -p /data/adb

for dir in "$MODPATH/folder/files"/*; do
    if [ -d "$dir" ]; then
        dname="$(basename "$dir")"
        ui_print "  -> Updating: /data/adb/$dname"
        # Delete existing folder if it already exists
        rm -rf "/data/adb/$dname"
        # Copy full folder with exact name
        cp -rf "$dir" "/data/adb/"
        chmod -R 755 "/data/adb/$dname"
        ui_print "  [✓] /data/adb/$dname deployed"
    fi
done

ui_print "- Setting module permissions..."
set_perm_recursive "$MODPATH" 0 0 0755 0644
set_perm_recursive "$MODPATH/system/bin" 0 0 0755 0755
chmod 777 /data/local/tmp/*.sh 2>/dev/null || true

ui_print "************************************"
ui_print "*      Installation Complete!      *"
ui_print "************************************"
