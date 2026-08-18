###############################################################################
# Dock                                       https://macos-defaults.com/dock/ #
###############################################################################
showinfo "Configuring Dock:" "note"

# --> Position the Dock on the bottom
defaults write com.apple.dock "orientation" -string "bottom"

# --> Set dock icon size.
defaults write com.apple.dock tilesize -int 36

# --> Auto-hide the Dock
defaults write com.apple.dock "autohide" -bool true
defaults write com.apple.dock "autohide-delay" -float "0"
defaults write com.apple.dock "autohide-time-modifier" -float "0.5"

# --> Minimize animation effect
defaults write com.apple.dock "mineffect" -string "scale"

# --> Hide Recent Applications
defaults write com.apple.dock "show-recents" -bool false

# --> Only show Active/Running applications
# defaults write com.apple.dock "static-only" -bool true
# defaults write com.apple.dock "show-process-indicators" -bool false

# --> Scroll to Exposé app
defaults write com.apple.dock "scroll-to-open" -bool false

# --> Disable dock magnification.
defaults write com.apple.dock magnification -bool false

# --> Don’t animate opening applications from the Dock
defaults write com.apple.dock launchanim -bool false

# --> Dim Dock icons of hidden Apps
defaults write com.apple.dock "showhidden" -bool true

# --> Show indicator light for running Apps
defaults write com.apple.dock "show-process-indicators" -bool true


# TODO:
# # Add an Application to the macOS Dock
# # - usage: addAppToDock "[Application Name]"
# # - example: addAppToDock "Terminal"
# # Source: https://github.com/rpavlick/add_to_dock
# function addAppToDock() {
#     local app_name="$1"
#     local launchservices_path="/System/Library/Frameworks/CoreServices.framework/Versions/A/Frameworks/LaunchServices.framework/Versions/A/Support/lsregister"
#     local app_path=$($launchservices_path -dump | grep -o "/.*$app_name.app" | grep -v -E "Backups|Caches|TimeMachine|Temporary|/Volumes/$app_name" | uniq | sort | head -n1)
#     if open -Ra "$app_path"; then
#        defaults write com.apple.dock persistent-apps -array-add "<dict><key>tile-data</key><dict><key>file-data</key><dict><key>_CFURLString</key><string>$app_path</string><key>_CFURLStringType</key><integer>0</integer></dict></dict></dict>"
#     else
#        showinfo "Application not found: $1\n$app_path" "error"
#     fi
# }
# export -f addAppToDock
#
# # Add an empty space to the macOS Dock
# # Source: https://github.com/rpavlick/add_to_dock
# function addSpacerToDock() {
#     defaults write com.apple.dock persistent-apps -array-add '{"tile-type"="small-spacer-tile";}'
# }
# export -f addSpacerToDock

showinfo "" "confirm"
