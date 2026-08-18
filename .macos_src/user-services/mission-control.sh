###############################################################################
# Mission Control                                                             #
###############################################################################
showinfo "Configuring Mission Control:" "note"

# Speed up Mission Control animations
defaults write com.apple.dock expose-animation-duration -float 0.1

# Don’t group windows by application in Mission Control
# (i.e. use the old Exposé behavior instead)
defaults write com.apple.dock expose-group-by-app -bool false

# Don’t automatically rearrange Spaces based on most recent use
defaults write com.apple.dock mru-spaces -bool false

# Disable the Launchpad gesture (pinch with thumb and three fingers)
defaults write com.apple.dock showLaunchpadGestureEnabled -int 0

# -- Hot corners --
# Possible values:
#    0: not assigned
#    2: Mission Control
#    3: Show application windows
#    4: Desktop
#    5: Start screen saver
#    6: Disable screen saver
#    7: Dashboard
#   10: Put display to sleep
#   11: Launchpad
#   12: Notification Center
#   13: Lock Screen
# --> Top left screen corner → Start screen saver
defaults write com.apple.dock "wvous-tl-corner" -int 5
defaults write com.apple.dock "wvous-tl-modifier" -int 0
# --> Top right screen corner → Do nothing
defaults write com.apple.dock "wvous-tr-corner" -int 0
defaults write com.apple.dock "wvous-tr-modifier" -int 0
# --> Bottom left screen corner → Do nothing
defaults write com.apple.dock "wvous-bl-corner" -int 0
defaults write com.apple.dock "wvous-bl-modifier" -int 0
# --> Bottom right screen corner → Do nothing
defaults write com.apple.dock "wvous-br-corner" -int 0
defaults write com.apple.dock "wvous-br-modifier" -int 0

# # Mission Control groups open windows by Application
# defaults write com.apple.dock "expose-group-apps" -bool TRUE

# # When selecting Application, switch to Space with its open windows
# defaults write com.apple.dock "AppleSpacesSwitchOnActivate" -bool TRUE

# # Each Display uses an independent Space
# defaults write com.apple.spaces "spans-displays" -bool FALSE

showinfo "" "confirm"
