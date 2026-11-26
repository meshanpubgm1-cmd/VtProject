SKIPUNZIP=0

ui_print "************************************"
ui_print "*         VtProject Module         *"
ui_print "*    KernelSU / Magisk / APatch    *"
ui_print "************************************"

# Copy scripts into /data/local/tmp so the app can auto-detect and run them
ui_print "- Deploying scripts to /data/local/tmp..."
mkdir -p /data/local/tmp

if [ -d "$MODPATH/scripts" ]; then
    cp -rf "$MODPATH/scripts/"* /data/local/tmp/
    chmod -R 777 /data/local/tmp/
fi

ui_print "- Setting permissions..."
set_perm_recursive "$MODPATH" 0 0 0755 0644
set_perm_recursive "$MODPATH/system/bin" 0 0 0755 0755
chmod 777 /data/local/tmp/*.sh 2>/dev/null || true

ui_print "- Installation complete!"
