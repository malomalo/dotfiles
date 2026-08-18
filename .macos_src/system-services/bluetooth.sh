###############################################################################
# Bluetooth accessories                                                       #
###############################################################################
showinfo "Enabling high quatily sound for Bluetooth headphones:" "note"

# Increase sound quality for Bluetooth headphones/headsets
defaults write com.apple.BluetoothAudioAgent "Apple Bitpool Min (editable)" -int 40

showinfo "" "confirm"