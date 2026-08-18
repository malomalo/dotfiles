###############################################################################
# Safari & WebKit                                                             #
###############################################################################
showinfo "Configuring Safari / Webkit:" "note"

# --- Input ---

# Enable continuous spellchecking
defaults write com.apple.Safari WebContinuousSpellCheckingEnabled -bool true

# Disable auto-correct
defaults write com.apple.Safari WebAutomaticSpellingCorrectionEnabled -bool false

# -- GUI --

# Set Safari’s home page to `about:blank` for faster loading
defaults write com.apple.Safari HomePage -string "about:blank"

# Hide Safari’s bookmarks bar by default
defaults write com.apple.Safari ShowFavoritesBar -bool false

# Hide Safari’s sidebar in Top Sites
defaults write com.apple.Safari ShowSidebarInTopSites -bool false

# Disable Safari’s thumbnail cache for History and Top Sites
defaults write com.apple.Safari DebugSnapshotsUpdatePolicy -int 2

# Make Safari’s search banners default to Contains instead of Starts With
defaults write com.apple.Safari FindOnPageMatchesWordStartsOnly -bool false

# Remove useless icons from Safari’s bookmarks bar
defaults write com.apple.Safari ProxiesInBookmarksBar "()"


# -- Auto-playing media --

# Disable auto-playing video
defaults write com.apple.Safari WebKitMediaPlaybackAllowsInline -bool false
defaults write com.apple.SafariTechnologyPreview WebKitMediaPlaybackAllowsInline -bool false
defaults write com.apple.Safari com.apple.Safari.ContentPageGroupIdentifier.WebKit2AllowsInlineMediaPlayback -bool false
defaults write com.apple.SafariTechnologyPreview com.apple.Safari.ContentPageGroupIdentifier.WebKit2AllowsInlineMediaPlayback -bool false


# -- Privacy --

# Don’t send search queries to Apple
defaults write com.apple.Safari "UniversalSearchEnabled" -bool FALSE
defaults write com.apple.Safari "SuppressSearchSuggestions" -bool TRUE
defaults write com.apple.Safari "SearchProviderShortName" -string "DuckDuckGo"

# Enable “Do Not Track”
defaults write com.apple.Safari "SendDoNotTrackHTTPHeader" -bool true


# -- Security --

# Show the full URL in the address bar (note: this still hides the scheme)
defaults write com.apple.Safari "ShowFullURLInSmartSearchField" -bool TRUE
defaults write com.apple.Safari "ShowOverlayStatusBar" -bool TRUE

# Prevent Safari from opening ‘safe’ files automatically after downloading
defaults write com.apple.Safari "AutoOpenSafeDownloads" -bool FALSE

# Warn about fraudulent websites
defaults write com.apple.Safari "WarnAboutFraudulentWebsites" -bool TRUE

# Update extensions automatically
#defaults write com.apple.Safari "InstallExtensionUpdatesAutomatically" -bool TRUE

# Block pop-up windows
defaults write com.apple.Safari WebKitJavaScriptCanOpenWindowsAutomatically -bool false
defaults write com.apple.Safari com.apple.Safari.ContentPageGroupIdentifier.WebKit2JavaScriptCanOpenWindowsAutomatically -bool false

# Disable Java
defaults write com.apple.Safari WebKitJavaEnabled -bool false
defaults write com.apple.Safari com.apple.Safari.ContentPageGroupIdentifier.WebKit2JavaEnabled -bool false
defaults write com.apple.Safari com.apple.Safari.ContentPageGroupIdentifier.WebKit2JavaEnabledForLocalFiles -bool false

# Disable plug-ins
defaults write com.apple.Safari WebKitPluginsEnabled -bool false
defaults write com.apple.Safari com.apple.Safari.ContentPageGroupIdentifier.WebKit2PluginsEnabled -bool false


# -- AutoFill --

# Disable AutoFill
defaults write com.apple.Safari AutoFillFromAddressBook -bool false
defaults write com.apple.Safari AutoFillPasswords -bool false
defaults write com.apple.Safari AutoFillCreditCardData -bool false
defaults write com.apple.Safari AutoFillMiscellaneousForms -bool false


# -- Developer Tools --

# Enable the Develop menu and the Web Inspector in Safari
# Web views, add a contextual menu item for showing the Web Inspector
defaults write NSGlobalDomain "WebKitDeveloperExtras" -bool TRUE
defaults write com.apple.Safari "IncludeDevelopMenu" -bool TRUE
defaults write com.apple.Safari "WebKitDeveloperExtrasEnabledPreferenceKey" -bool TRUE
defaults write com.apple.Safari "com.apple.Safari.ContentPageGroupIdentifier.WebKit2DeveloperExtrasEnabled" -bool TRUE

# Enable Safari’s debug menu
defaults write com.apple.Safari IncludeInternalDebugMenu -bool true


showinfo "" "confirm"