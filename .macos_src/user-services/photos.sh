###############################################################################
# Photos                                                                      #
###############################################################################
showinfo "Configuring Photos:" "note"

# Prevent Photos from opening automatically when devices are plugged in
defaults -currentHost write com.apple.ImageCapture "disableHotPlug" -bool true

showinfo "" "confirm"