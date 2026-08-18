###############################################################################
# Input (Keyboard & Mouse)                                                    #
###############################################################################
showinfo "Configuring Input Devices:" "notice"

# --> Keyboard --

# Stop iTunes from responding to the keyboard media keys
launchctl unload -w /System/Library/LaunchAgents/com.apple.rcd.plist 2> /dev/null

# Text correction
showinfo "Disabling annoying automatic Text corrections:" "note"
	# Disable automatic capitalization.
	defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool false

	# Disable peroid substitution.
	defaults write NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled -bool false

	# Disable smart quotes.
	defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false

	# Disable smart dashes.
	defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false

	# Disable auto-correct.
	defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false

	# Disable text-completion.
	defaults write NSGlobalDomain NSAutomaticTextCompletionEnabled -bool false
showinfo "" "confirm"

# Enable full keyboard access for all controls
# (e.g. enable Tab in modal dialogs)
defaults write NSGlobalDomain AppleKeyboardUIMode -int 3

# Disable press-and-hold for keys in favor of key repeat
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false

# Set a blazingly fast keyboard repeat rate
defaults write NSGlobalDomain KeyRepeat -int 1
defaults write NSGlobalDomain InitialKeyRepeat -int 15

if ifMacBook; then
  # Automatically illuminate built-in MacBook keyboard in low light
  defaults write com.apple.BezelServices kDim -bool true

  # Turn off keyboard illumination when computer is not used for 5 minutes
  defaults write com.apple.BezelServices kDimTime -int 300
fi

# if [ "$fnKeyFunction" != 'off' ] || [ "$fnKeyFunction" != false ]; then
#     showinfo "Changing fn 🌐 key functionality:" "note"
#
# 		# Keyboard fn 🌐 key shows Emoji & Symbols popup. Supported values:
# 		# --> 0 = No function / do nothing (default)
# 		# --> 1 = Change keyboard input source
# 		# --> 2 = Show "Emoji & Symbols"
# 		# --> 3 = Start Dictation (press 2x)
# 		function useFnKeyFor(){
# 		    local changeMode=false
# 		    local configFnKeyFunction=$1
# 		    case "$configFnKeyFunction" in
# 		        off) changeMode=0;;
# 		        language) changeMode=1;;
# 		        emoji) changeMode=2;;
# 		        dictation) changeMode=3;;
# 		        *) changeMode=false;;
# 		    esac
#
# 		    if [ "$changeMode" != false ]; then
# 		        defaults write com.apple.HIToolbox "AppleFnUsageType" -int $changeMode
# 		    fi
# 		}
# 		useFnKeyFor "$fnKeyFunction"
#
#     showinfo "" "confirm"
# fi


# --> Mouse & Trackpad --

# Disable ‘natural’ scrolling
defaults write NSGlobalDomain "com.apple.swipescrolldirection" -bool FALSE

# --> Mouse --

# Increase Mouse speed
defaults write -g com.apple.mouse.scaling -float 1.5

# --> Trackpad --

if ifMacBook; then
	# Increase Tracking speed:
	defaults write -g com.apple.trackpad.scaling -float 2.5

	# Trackpad: enable tap to click for this user and for the login screen
	defaults -currentHost write NSGlobalDomain com.apple.mouse.tapBehavior -int 1
	defaults write NSGlobalDomain com.apple.mouse.tapBehavior -int 1
	defaults write NSGlobalDomain com.apple.trackpad.forceClick -bool false

	# Use scroll gesture with the Ctrl (^) modifier key to zoom
	#defaults write com.apple.universalaccess closeViewScrollWheelToggle -bool true
	#defaults write com.apple.universalaccess HIDScrollZoomModifierMask -int 262144
	# Follow the keyboard focus while zoomed in
	#defaults write com.apple.universalaccess closeViewZoomFollowsFocus -bool true

	# Trackpad: only two fingers to right-click, no other shenanigans.
	defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -int 0
	defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad DragLock -int 0
	defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Dragging -int 0
	defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadCornerSecondaryClick -int 0
	defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadFiveFingerPinchGesture -int 0
	defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadFourFingerHorizSwipeGesture -int 0
	defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadFourFingerPinchGesture -int 0
	defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadFourFingerVertSwipeGesture -int 0
	defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadHandResting -int 1
	defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadHorizScroll -int 1
	defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadMomentumScroll -int 1
	defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadPinch -int 0
	defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadRightClick -int 1
	defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadRotate -int 0
	defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadScroll -int 1
	defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadThreeFingerDrag -int 0
	defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadThreeFingerHorizSwipeGesture -int 0
	defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadThreeFingerTapGesture -int 0
	defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadThreeFingerVertSwipeGesture -int 0
	defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadTwoFingerDoubleTapGesture -int 0
	defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadTwoFingerFromRightEdgeSwipeGesture -int 3
	defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad USBMouseStopsTrackpad -int 0
	defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad UserPreferences -int 1
	defaults -currentHost write NSGlobalDomain com.apple.trackpad.enableSecondaryClick -int 1
	defaults -currentHost write NSGlobalDomain com.apple.trackpad.threeFingerHorizSwipeGesture -int 0
	defaults write NSGlobalDomain AppleEnableSwipeNavigateWithScrolls -int 0

	showinfo "" "confirm"
fi

showinfo "" "confirm"
