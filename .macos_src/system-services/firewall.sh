###############################################################################
# FileWall                                                                    #
###############################################################################
showinfo "Enabling FileWall:" "note"

# Enable Stealthmode
sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setstealthmode on
sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setglobalstate on

showinfo "" "confirm"