###############################################################################
# Clock                                                                       #
###############################################################################
showinfo "Configuring Clock:" "note"


# Set clock format.
defaults write com.apple.menuextra.clock DateFormat -string "EEE MMM d  h:mm:ss"

defaults write com.apple.menuextra.clock "FlashDateSeparators" -bool TRUE
defaults write com.apple.menuextra.clock "IsAnalog" -bool FALSE
defaults write com.apple.menuextra.clock "ShowAMPM" -bool FALSE
defaults write com.apple.menuextra.clock "Show24Hour" -bool TRUE
defaults write com.apple.menuextra.clock "ShowDate" -bool TRUE
defaults write com.apple.menuextra.clock "ShowDayOfWeek" -bool TRUE
defaults write com.apple.menuextra.clock "ShowSeconds" -bool TRUE

showinfo "" "confirm"