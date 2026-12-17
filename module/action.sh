#!/system/bin/sh
echo "=== CX Dark Overlay diagnostics ==="
echo "Device : $(getprop ro.product.device) ($(getprop ro.product.model))"
echo "Android: $(getprop ro.build.version.release) / SDK $(getprop ro.build.version.sdk)"
echo
echo "--- cmd overlay list (cx) ---"
cmd overlay list 2>/dev/null | grep -i -B2 -A2 cxfileexplorer || echo "(not found)"
echo
echo "--- CX package ---"
dumpsys package com.cxinventor.file.explorer 2>/dev/null | grep -E "versionName|versionCode" | head -4
echo
echo "--- cmd overlay dump ---"
cmd overlay dump com.ricky.cxfileexplorer.darkoverlay 2>/dev/null
echo
echo "--- idmap files ---"
ls -la /data/resource-cache/ 2>/dev/null | grep -i cx || echo "(no CX idmap / not readable)"
echo
echo "--- logcat idmap (latest) ---"
logcat -d 2>/dev/null | grep -i idmap | tail -20

echo
echo "--- recent CX crashes (AndroidRuntime) ---"
logcat -d 2>/dev/null | grep -A 25 "FATAL EXCEPTION" | tail -60
