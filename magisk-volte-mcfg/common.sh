#!/system/bin/sh
# Shared helpers for the VoLTE modem config module.
#
# Sourced by post-fs-data.sh, service.sh, ctl.sh and action.sh. The caller
# must set MODDIR first:
#
#     MODDIR=${0%/*}
#     . "$MODDIR/common.sh"

LOG=$MODDIR/apply.log
DEFAULT=$MODDIR/catchall.conf
OVERLAY=$MODDIR/system/vendor/modemconf
OFF_FLAG=$MODDIR/disable

log() { echo "$(date '+%Y-%m-%d %H:%M:%S') $*" >> "$LOG" 2>/dev/null; }

# Sony S-code, e.g. S40.2.
is_sid() {
    case "$1" in
        S[0-9]*.[0-9]*) return 0 ;;
    esac
    return 1
}

# Print the S-code of every SIM slot that has one resolved.
active_ids() {
    for slot in 0 1; do
        id=$(getprop "persist.somc.cust.modem$slot")
        is_sid "$id" && echo "$id"
    done
}

module_disabled() { [ -f "$OFF_FLAG" ]; }

# Create system/vendor/modemconf/<id>/modem.conf inside the module, so the
# next overlay mount includes it. ROM-shipped configs are left alone.
#
# The caller must run this before the overlay is mounted (post-fs-data) or
# accept that the new file only applies on the next boot.
#
# Returns 0 when a file was created, 1 when nothing was needed, 2 on error.
ensure_overlay() {
    id=$1

    [ -f "$OVERLAY/$id/modem.conf" ] && return 1
    [ -f "/vendor/modemconf/$id/modem.conf" ] && return 1
    [ -f "$DEFAULT" ] || return 2

    mkdir -p "$OVERLAY/$id" 2>/dev/null || return 2
    if cp -f "$DEFAULT" "$OVERLAY/$id/modem.conf" 2>/dev/null; then
        chmod 0644 "$OVERLAY/$id/modem.conf"
        chcon u:object_r:vendor_file:s0 "$OVERLAY/$id/modem.conf" 2>/dev/null
        return 0
    fi

    rmdir "$OVERLAY/$id" 2>/dev/null
    return 2
}

# Add the config to the live /vendor tree for a SIM that appeared after boot.
# Magisk mounts /vendor/modemconf as a writable tmpfs merge, so this works
# while booted and disappears on the next reboot.
#
# Returns 0 when written now, 1 when already present, 2 on error.
ensure_live() {
    id=$1
    target=/vendor/modemconf/$id/modem.conf

    [ -f "$target" ] && return 1

    src=$OVERLAY/$id/modem.conf
    [ -f "$src" ] || src=$DEFAULT
    [ -f "$src" ] || return 2

    mkdir -p "${target%/*}" 2>/dev/null || return 2
    if cp -f "$src" "$target" 2>/dev/null; then
        chmod 0644 "$target"
        chcon u:object_r:vendor_file:s0 "$target" 2>/dev/null
        return 0
    fi

    rmdir "${target%/*}" 2>/dev/null
    return 2
}

# Reload the modem config without a full reboot.
bounce_radio() {
    log "bouncing radio via airplane mode"
    settings put global airplane_mode_on 1 >/dev/null 2>&1
    am broadcast -a android.intent.action.AIRPLANE_MODE --ez state true >/dev/null 2>&1
    sleep 5
    settings put global airplane_mode_on 0 >/dev/null 2>&1
    am broadcast -a android.intent.action.AIRPLANE_MODE --ez state false >/dev/null 2>&1
    sleep 2
}
