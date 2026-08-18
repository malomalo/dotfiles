###############################################################################
# Airdrop                                                                     #
###############################################################################
showinfo "Enabling AirDrop through Ethernet:" "note"

# Enable AirDrop over Ethernet and on unsupported Macs running Lion
defaults write com.apple.NetworkBrowser "BrowseAllInterfaces" -bool true

showinfo "" "confirm"