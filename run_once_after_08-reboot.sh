#!/usr/bin/env bash
set -eu

# Final bootstrap step: offer a reboot so all changes (macOS defaults, login
# shell, etc.) take effect. This runs once, at the very end of the apply.

# Only prompt on an interactive terminal; skip silently in non-interactive runs
# (CI, `chezmoi apply` piped, etc.) so it never hangs.
[ -t 0 ] || exit 0

echo
echo "✅ Setup complete."
printf "Reboot now for all changes to take effect? [y/N] "
read -r reply

case "$reply" in
    [Yy]*)
        # Prime sudo now, while we still have a TTY, so the detached reboot
        # below won't stall waiting for a password.
        sudo -v
        echo "Rebooting in 5 seconds…"
        # Detach the reboot: sleep briefly so chezmoi can finish and exit
        # cleanly, then reboot. nohup + background keeps it alive after chezmoi
        # (and this script) have exited.
        nohup bash -c 'sleep 5; sudo reboot' >/dev/null 2>&1 &
        ;;
    *)
        echo "Skipping reboot. Run 'sudo reboot' later to apply everything."
        ;;
esac
