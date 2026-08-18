###############################################################################
# Energy                                                                      #
###############################################################################
showinfo "Configuring Energy:" "note"

if ifMacBook; then
  sudo pmset -a lidwake 1         # Enable lid wakeup
  sudo pmset -c sleep 0           # Disable machine sleep while charging
  sudo pmset -b sleep 15          # Sleep after 15 minutes on battery
fi

sudo pmset -a displaysleep 10   # Sleep the display after 10 minutes

# Hibernation mode
# 0: Disable hibernation (speeds up entering sleep mode)
# 3: Copy RAM to disk so the system state can still be restored in case of a
#    power failure.
sudo pmset -a hibernatemode 0

# Remove the sleep image file to save disk space
sudo rm -f /private/var/vm/sleepimage
# Create a zero-byte file instead…
sudo touch /private/var/vm/sleepimage
# …and make sure it can’t be rewritten
sudo chflags uchg /private/var/vm/sleepimage

showinfo "" "confirm"
