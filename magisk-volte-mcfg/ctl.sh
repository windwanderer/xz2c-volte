#!/system/bin/sh
# Control the VoLTE modem config module.
#
#   ctl.sh status    show module state, SIM S-codes and the effective config
#   ctl.sh enable    enable the module (applies on the next boot)
#   ctl.sh restore   disable the module, i.e. return to the stock config
#   ctl.sh apply     add configs for the current SIMs and bounce the radio
#   ctl.sh bounce    just bounce the radio
#
# Used by action.sh and webroot/index.html, and safe to run by hand:
#   adb shell su -c 'sh /data/adb/modules/volte_mcfg/ctl.sh status'

MODDIR=${0%/*}
. "$MODDIR/common.sh"

do_status() {
    if module_disabled; then
        echo "Module:  DISABLED (stock config)"
    else
        echo "Module:  ENABLED"
    fi
    echo "Config:  $(head -n 1 "$DEFAULT" 2>/dev/null)"
    echo

    # persist.somc.cust.modem* is not populated on every ROM. Only print SIM
    # lines when a slot actually resolved to an S-code, so the page does not
    # fill up with "(no S-code yet)" on devices where the config still works.
    shown=0
    for slot in 0 1; do
        id=$(getprop "persist.somc.cust.modem$slot")
        is_sid "$id" || continue
        target=/vendor/modemconf/$id/modem.conf
        if [ -f "$target" ]; then
            echo "SIM $((slot + 1)):  $id -> $(head -n 1 "$target" 2>/dev/null)"
        else
            echo "SIM $((slot + 1)):  $id -> (no modem.conf)"
        fi
        shown=1
    done
    [ "$shown" = "1" ] && echo

    echo "Carrier configs:"
    found=0
    for conf in "$OVERLAY"/*/modem.conf; do
        [ -f "$conf" ] || continue
        id=${conf%/modem.conf}
        id=${id##*/}
        echo "  $id -> $(head -n 1 "$conf" 2>/dev/null)"
        found=1
    done
    [ "$found" = "1" ] || echo "  (none)"
    echo

    echo "--- last log ---"
    tail -n 12 "$LOG" 2>/dev/null || echo "(no log yet)"
}

do_enable() {
    if module_disabled; then
        rm -f "$OFF_FLAG"
        log "ctl: enabled"
        echo "Module enabled. Reboot to activate the overlay."
    else
        echo "Module is already enabled."
    fi

    echo
    echo "Preparing configs for the current SIMs..."
    for id in $(active_ids); do
        ensure_overlay "$id"
        case $? in
            0) echo "  $id: config added" ;;
            2) echo "  $id: could not add config" ;;
        esac
    done
}

do_restore() {
    if module_disabled; then
        echo "Module is already disabled."
        return
    fi

    : > "$OFF_FLAG"
    log "ctl: restored to stock (module disabled)"
    echo "Module disabled. Reboot to unload the overlay and return to the stock config."
    echo "Dynamic configs stay in $OVERLAY and are ignored while the module is disabled."
}

do_apply() {
    if module_disabled; then
        echo "Module is disabled. Run 'enable' and reboot first."
        return
    fi

    changed=0

    for id in $(active_ids); do
        ensure_overlay "$id"
        if [ $? -eq 0 ]; then
            echo "  $id: config prepared for next boot"
            changed=1
        fi

        ensure_live "$id"
        case $? in
            0) echo "  $id: config applied now"; changed=1 ;;
            2) echo "  $id: cannot apply while booted, reboot needed" ;;
        esac
    done

    if [ "$changed" = "1" ]; then
        bounce_radio
        echo "Radio bounced."
    else
        echo "Configs are already in place."
    fi
}

case "$1" in
    status|"") do_status ;;
    enable)    do_enable ;;
    restore)   do_restore ;;
    apply)     do_apply ;;
    bounce)    bounce_radio; echo "Radio bounced." ;;
    *)
        echo "Usage: $0 {status|enable|restore|apply|bounce}"
        exit 1
        ;;
esac
