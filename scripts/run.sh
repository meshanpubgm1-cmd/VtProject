#!/system/bin/sh
echo "========================================"
echo "          VtProject Shell Runner (v1.4.2)"
echo "========================================"
echo "Running in /data/local/tmp under root (uid=$(id -u))"
echo ""
echo "Select an option:"
echo "  1) Run Task Alpha"
echo "  2) Run Task Beta"
echo "  3) Show Device Details"
echo "  4) Exit"
echo ""
printf "Enter choice [1-4]: "
read choice

case "$choice" in
    1)
        echo "[+] Executing Task Alpha..."
        sleep 1
        echo "[✓] Task Alpha completed successfully."
        ;;
    2)
        echo "[+] Executing Task Beta..."
        sleep 1
        echo "[✓] Task Beta completed successfully."
        ;;
    3)
        echo "[i] OS Version: $(getprop ro.build.version.release)"
        echo "[i] Device Model: $(getprop ro.product.model)"
        echo "[i] Uptime: $(uptime)"
        ;;
    4)
        echo "Exiting."
        exit 0
        ;;
    *)
        echo "[!] Invalid option selected: $choice"
        ;;
esac
