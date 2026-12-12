#!/system/bin/sh
# Magisk post-fs-data script.
#
# Runs before Magisk applies the module overlay, so the ROM's real /vendor is
# still visible here. For every SIM slot that already has an S-code persisted
# from the previous boot, make sure the module has a config for it:
#
#   * S-code shipped in system/vendor/modemconf -> nothing to do
#   * ROM ships a config for the S-code          -> leave it alone
#   * anything else                              -> copy catchall.conf
#
# The file is written into the module folder on /data, never into /vendor.
# Magisk re-scans module files after this script, so a new folder is mounted
# in the same boot and the vendor partition keeps no trace of the module.

MODDIR=${0%/*}
. "$MODDIR/common.sh"

module_disabled && exit 0

for id in $(active_ids); do
    ensure_overlay "$id"
    case $? in
        0) log "post-fs-data: added config for $id" ;;
        2) log "post-fs-data: could not add config for $id" ;;
    esac
done
