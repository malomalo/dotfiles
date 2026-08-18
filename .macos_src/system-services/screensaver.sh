###############################################################################
# Screen Saver                                                                #
###############################################################################
showinfo "Configuring Screensaver:" "note"

# Require password immediately after sleep or screen saver begins
defaults write com.apple.screensaver "askForPassword" -int 1
defaults write com.apple.screensaver "askForPasswordDelay" -int 0

showinfo "" "confirm"