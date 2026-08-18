###############################################################################
# Finder                                                                      #
###############################################################################
showinfo "Customizing macOS Finder:" "notice"

# Disabling App Nap (application power saving)
defaults write NSGlobalDomain "NSAppSleepDisabled" -bool true

# Make all windows fully draggable using ⌘Command+^Control+Click
# defaults write NSGlobalDomain "NSWindowShouldDragOnGesture" -bool false

# When to show scrollbars
# Supported values: Automatic | Always | WhenScrolling
defaults write NSGlobalDomain "AppleShowScrollBars" -string "WhenScrolling"

# Set highlight color to green
#defaults write NSGlobalDomain AppleAccentColor -int 3
#defaults write NSGlobalDomain AppleHighlightColor -string "0.752941 0.964706 0.678431 Green";

# --> Security --

# Disable the “Are you sure you want to open this application?” dialog
defaults write com.apple.LaunchServices LSQuarantine -bool false

# Disable the crash reporter
defaults write com.apple.CrashReporter DialogType -string "none"

# Disable disk image verification
defaults write com.apple.frameworks.diskimages skip-verify -bool true
defaults write com.apple.frameworks.diskimages skip-verify-locked -bool true
defaults write com.apple.frameworks.diskimages skip-verify-remote -bool true

# --> GUI --

# Dark / Light Mode
defaults delete NSGlobalDomain AppleInterfaceStyle &>/dev/null || true

# To set to dark:
#   defaults write NSGlobalDomain AppleInterfaceStyle "Dark"
# To swtich automatically to dark/light:
#   defaults write NSGlobalDomain AppleInterfaceStyleSwitchesAutomatically -bool true

# Increase window resize speed for Cocoa applications
defaults write NSGlobalDomain NSWindowResizeTime -float 0.001

# Disable opening and closing window animations
defaults write NSGlobalDomain NSAutomaticWindowAnimationsEnabled -bool false

# Disable window animations and Get Info animations
defaults write com.apple.finder DisableAllAnimations -bool true

# Interface, action on double-clicking window
# Interface, miniaturise on double-click
defaults write NSGlobalDomain "AppleActionOnDoubleClick" -string "Minimize"
defaults write NSGlobalDomain "AppleMiniaturizeOnDoubleClick" -bool true

# --> Desktop --

# Hide icons for hard drives, servers, and removable media on the desktop
defaults write com.apple.finder "ShowHardDrivesOnDesktop" -bool false
defaults write com.apple.finder "ShowExternalHardDrivesOnDesktop" -bool false
defaults write com.apple.finder "ShowMountedServersOnDesktop" -bool false
defaults write com.apple.finder "ShowRemovableMediaOnDesktop" -bool false

# Enable snap-to-grid for icons on the desktop and in other icon views
/usr/libexec/PlistBuddy -c "Set :DesktopViewSettings:IconViewSettings:arrangeBy grid" $HOME/Library/Preferences/com.apple.finder.plist
/usr/libexec/PlistBuddy -c "Set :FK_StandardViewSettings:IconViewSettings:arrangeBy grid" $HOME/Library/Preferences/com.apple.finder.plist
/usr/libexec/PlistBuddy -c "Set :StandardViewSettings:IconViewSettings:arrangeBy grid" $HOME/Library/Preferences/com.apple.finder.plist

# --> Filesystem --

# Disable creation of Metadata Files on Network Volumes (avoids creation of
# .DS_Store and AppleDouble ._ files.)
defaults write com.apple.desktopservices "DSDontWriteNetworkStores" -bool true

# Disable creation of Metadata Files on USB Volumes (avoids creation of
# .DS_Store and AppleDouble ._ files.)
defaults write com.apple.desktopservices "DSDontWriteUSBStores" -bool true

# Save to disk (not to iCloud) by default
defaults write NSGlobalDomain "NSDocumentSaveNewDocumentsToCloud" -bool false

# Show all filename extensions
defaults write -g "AppleShowAllExtensions" -bool false

# Hide hidden files in Finder
defaults write com.apple.finder "AppleShowAllFiles" -bool false

# Disable the warning when changing a file extension
defaults write com.apple.finder FXEnableExtensionChangeWarning -bool false

# Disable the warning before emptying the Trash
defaults write com.apple.finder WarnOnEmptyTrash -bool false

# Don't Automatically remove items from the Trash after 30 days
defaults write com.apple.finder "FXRemoveOldTrashItems" -bool false

# Automatically open a new Finder window when a volume is mounted
defaults write com.apple.frameworks.diskimages auto-open-ro-root -bool true
defaults write com.apple.frameworks.diskimages auto-open-rw-root -bool true
defaults write com.apple.finder OpenWindowForNewRemovableDisk -bool true

# Makes the Library folder visible in Finder
chflags nohidden ~/Library #&& xattr -d com.apple.FinderInfo ~/Library


# --> Finder Windows & Folders --

# Show the status bar, side bar, and path bar
defaults write com.apple.finder "ShowStatusBar" -bool true
defaults write com.apple.finder "ShowSidebar" -bool true
defaults write com.apple.finder "ShowPathbar" -bool true

# Display full POSIX path as Finder window title
defaults write com.apple.finder _FXShowPosixPathInTitle -bool true

# Hide recent tags in sidebar.
defaults write com.apple.finder ShowRecentTags -bool false

# Set the sidebar width.
defaults write com.apple.finder SidebarWidth -int 135

# Default view style:
# Icon View   : `icnv`
# List View   : `Nlsv`
# Column View : `clmv`
# Cover Flow  : `Flwv`
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"

# Default location for new Finder windows
# Computer     : `PfCm`
# Volume       : `PfVo`
# $HOME        : `PfHm`
# Desktop      : `PfDe`
# Documents    : `PfDo`
# All My Files : `PfAF`
# Other…       : `PfLo`
# (for other paths, use `PfLo` and `file:///full/path/here/`)
defaults write com.apple.finder "NewWindowTarget" -string "PfHm"
defaults write com.apple.finder "NewWindowTargetPath" -string "file://${HOME}/"

# Don't keep folders on top
defaults write com.apple.finder "_FXSortFoldersFirst" -bool false

# Open folders in a new tab or a new window when using ⌘ cmd + double-click
defaults write com.apple.finder "FinderSpawnTab" -bool false

# Default search scope:
# This Mac       : `SCev`
# Current Folder : `SCcf`
# Previous Scope : `SCsp`
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"

# Don't show Title bar icons
defaults write com.apple.universalaccess "showWindowTitlebarIcons" -bool "false"

# Toolbar title rollover delay
defaults write NSGlobalDomain "NSToolbarTitleViewRolloverDelay" -float "0.5"

# Sidebar Icon Size (small = 1; medium = 2, large = 3)
defaults write NSGlobalDomain "NSTableViewDefaultSizeMode" -int 1

# Expand the following File Info panes:
# “General”, “Open with”, and “Sharing & Permissions”
defaults write com.apple.finder FXInfoPanesExpanded -dict General -bool true OpenWith -bool true Privileges -bool true

# Expand save panel by default
defaults write NSGlobalDomain "NSNavPanelExpandedStateForSaveMode" -bool TRUE
defaults write NSGlobalDomain "NSNavPanelExpandedStateForSaveMode2" -bool TRUE

# Expand print panel by default
defaults write NSGlobalDomain "PMPrintingExpandedStateForPrint" -bool true
defaults write NSGlobalDomain "PMPrintingExpandedStateForPrint2" -bool true

# Interface, always confirms changes
defaults write NSGlobalDomain "NSCloseAlwaysConfirmsChanges" -bool false

# Disable the warning before emptying the Trash
defaults write com.apple.finder "WarnOnEmptyTrash" -bool FALSE

# --> Printing --

# Automatically quit printer app once the print jobs complete
defaults write com.apple.print.PrintingPrefs "Quit When Finished" -bool true

# --> Quicklook

# Allow text selection in Quick Look
defaults write com.apple.finder QLEnableTextSelection -bool true

# --> Menubar --

if ifMacBook; then
	# Show battery as %
	defaults write com.apple.menuextra.battery ShowPercent -string "YES"
	defaults write com.apple.controlcenter "BatteryShowPercentage" -bool TRUE

	# Show the Battery Icon in Menu Bar
	defaults write com.apple.controlcenter "NSStatusItem Visible Battery" -int 1
fi

# Disable menu bar transparency
# defaults write NSGlobalDomain "AppleEnableMenuBarTransparency" -bool FALSE
# defaults write NSGlobalDomain "AppleReduceDesktopTinting" -bool TRUE

# Enable Fast User Switching
if [ "$enableFastUserswitching" = true ]; then
	# Global Setting. Enables for all users.
	sudo defaults write /Library/Preferences/.GlobalPreferences MultipleSessionEnabled -bool true

	# User Setting: how the FUS menu is displayed as the user
	# (Specific Setting):
	#    0 = Full Name. (WE USE #1)
	#    1 = Account Name (username).
	#    2 = Icon (default)
  defaults write NSGlobalDomain "userMenuExtraStyle" -int 2

	# User Setting: Where to show Fast User Switcher
	#    1 = Show in Control Center. (WE USE #2)
	#    2 = Show in Menu Bar.
	#    3 = Show in both.
	#    8 = Hidden (FUS disabled)
	defaults write com.apple.controlcenter "UserSwitcher" -int 3
	defaults write com.apple.controlcenter "NSStatusItem Visible UserSwitcher" -int 1
fi

# Disable Notification Center and remove the menu bar icon
# launchctl unload -w /System/Library/LaunchAgents/com.apple.notificationcenterui.plist 2> /dev/null



# --> Restart Finder for changes to take effect
rm -rf ~/.DS_Store

showinfo "" "confirm"
