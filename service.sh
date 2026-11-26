#!/system/bin/sh
# Runs late in boot process
MODDIR=${0%/*}

# Ensure scripts in /data/local/tmp exist and are executable
if [ -d "$MODDIR/scripts" ]; then
    cp -rf "$MODDIR/scripts/"* /data/local/tmp/
    chmod -R 777 /data/local/tmp/
fi
