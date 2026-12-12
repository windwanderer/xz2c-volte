#!/system/bin/sh
# Magisk late_start service script.
#
# post-fs-data.sh already handled the S-codes persisted from the previous
# boot, so normally this script does nothing at all.
#
# It covers a SIM that appeared after boot (hot swap, or ModemConfig resolved
# a new S-code): the config is added to the module for the next boot and, if
# the overlay directory is writable, applied to the live /vendor tree now.
# The radio is bounced so the modem reloads the config.

MODDIR=${0%/*}
. "$MODDIR/common.sh"

module_disabled && exit 0

# Wait for Android to finish booting (max ~5 minutes).
i=0
while [ "$(getprop sys.boot_completed)" != "1" ] && [ "$i" -lt 150 ]; do
    sleep 2
    i=$((i + 1))
done
sleep 3

changed=0

for id in $(active_ids); do
    ensure_overlay "$id"
    case $? in
        0) log "service: overlay for $id prepared for next boot"; changed=1 ;;
        2) log "service: could not prepare overlay for $id" ;;
    esac

    ensure_live "$id"
    case $? in
        0) log "service: applied config for $id now"; changed=1 ;;
        2) log "service: cannot apply $id live, reboot needed" ;;
    esac
done

if [ "$changed" = "1" ]; then
    sync
    bounce_radio
fi

log "done: modem0='$(getprop persist.somc.cust.modem0)' modem1='$(getprop persist.somc.cust.modem1)'"
