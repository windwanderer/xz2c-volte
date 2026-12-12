#!/system/bin/sh
# Magisk installer hook (sourced by module_installer.sh).
#
# Files under /vendor must carry the vendor SELinux label, otherwise the
# vendor modem-switcher service may not be able to read modem.conf even
# though the file exists. The Magisk installer would otherwise label them
# as system_file.
set_perm_recursive "$MODPATH/system/vendor" 0 0 0755 0644 u:object_r:vendor_file:s0
