#!/system/bin/sh
# Magisk "Action" button: apply the config to the current SIMs, then show status.
#
# Enabling and restoring the stock config is the job of the module switch on the
# same card (it writes the same 'disable' flag). This button covers what the
# switch cannot do while booted: a SIM that appeared after service.sh already
# ran gets its config written into the live /vendor overlay and the radio is
# bounced, with no reboot.

MODDIR=${0%/*}
. "$MODDIR/common.sh"

if module_disabled; then
    echo "Module is disabled (running on the stock config)."
    echo "Enable it with the module switch, reboot, then use this button."
    echo
    sh "$MODDIR/ctl.sh" status
    exit 0
fi

echo "Applying the modem config to the current SIMs..."
sh "$MODDIR/ctl.sh" apply
echo
sh "$MODDIR/ctl.sh" status
