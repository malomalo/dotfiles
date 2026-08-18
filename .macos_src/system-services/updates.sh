###############################################################################
# Software Updates                                                            #
###############################################################################
showinfo "Configuring Software Updates:" "note"

# Automatic update check
defaults write com.apple.SoftwareUpdate AutomaticCheckEnabled -bool false

# Check for software updates weekly (`dot update` includes software updates)
defaults write com.apple.SoftwareUpdate ScheduleFrequency -string 7

# Download newly available updates in background
defaults write com.apple.SoftwareUpdate AutomaticDownload -bool false

# Install System data files & security updates
defaults write com.apple.SoftwareUpdate CriticalUpdateInstall -bool false

# Turn on app auto-update
defaults write com.apple.commerce AutoUpdate -bool false

# Allow the App Store to reboot machine on macOS updates
defaults write com.apple.commerce AutoUpdateRestartRequired -bool false

showinfo "" "confirm"
