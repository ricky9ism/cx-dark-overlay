#!/system/bin/sh
ui_print "***************************************"
ui_print " CX Dark Overlay v3.6"
ui_print "***************************************"
ui_print "- Device : $(getprop ro.product.device) ($(getprop ro.product.model))"
ui_print "- Android: $(getprop ro.build.version.release) / SDK $(getprop ro.build.version.sdk)"
ui_print "- Target : com.cxinventor.file.explorer"
ui_print "- The original CX APK is not modified, this is a separate overlay."
ui_print "! If the UI looks broken, disable/remove"
ui_print "! this module and reboot to go back to normal."
set_perm_recursive "$MODPATH" 0 0 0755 0644
set_perm "$MODPATH/system/product/overlay/CXDarkOverlay.apk" 0 0 0644 u:object_r:system_file:s0
set_perm "$MODPATH/action.sh" 0 0 0755
ui_print "Install complete. REBOOT first, then open CX."
ui_print "***************************************"
