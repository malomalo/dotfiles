###############################################################################
# Screenshots                         https://macos-defaults.com/screenshots/ #
###############################################################################
showinfo "Improving Screenshots:" "note"

SCREENSHOTS_DIR="${HOME}/Screenshots"

# --> Disable shadow
defaults write com.apple.screencapture "disable-shadow" -bool true

# --> Include DateTime in Screenshot filenames
defaults write com.apple.screencapture "include-date" -bool true

# --> Location
mkdir -p "${SCREENSHOTS_DIR}"
defaults write com.apple.screencapture "location" -string "${SCREENSHOTS_DIR}"

# --> Don't display a thumbnail after taking a screenshot.
defaults write com.apple.screencapture "show-thumbnail" -bool false

# --> Screenshot Format
defaults write com.apple.screencapture type -string "png"

showinfo "" "confirm"
