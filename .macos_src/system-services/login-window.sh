###############################################################################
# Login Window                                                                #
###############################################################################
showinfo "Configuring Login Window:" "note"

# Reveal IP address, hostname, OS version, etc. when clicking the clock
# in the login window
sudo defaults write /Library/Preferences/com.apple.loginwindow AdminHostInfo HostName


# Disable 'Shutdown' button
# defaults write com.apple.loginwindow "ShutDownDisabled" -bool TRUE

# Disable 'Restart' button
# defaults write com.apple.loginwindow "RestartDisabled" -bool TRUE

showinfo "" "confirm"
