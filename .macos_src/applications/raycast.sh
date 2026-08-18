################################################################################
## Raycast
################################################################################
# NOTE: only Raycast's app-level preferences live in `defaults`. Extensions,
# quicklinks, snippets, and per-command hotkeys live in Raycast's encrypted
# database (~/Library/Application Support/com.raycast.macos) and are NOT
# captured here — migrate those with Raycast's Export/Import (.rayconfig).
showinfo "Raycast:" "note"
brew install --cask raycast

# Window / behavior
defaults write com.raycast.macos raycastGlobalHotkey -string "Command-49"   # ⌘-Space
defaults write com.raycast.macos raycastPreferredWindowMode -string "compact"
defaults write com.raycast.macos raycastWindowPresentationMode -int 0
defaults write com.raycast.macos raycastWindowEscapeKeyBehavior -int 0
defaults write com.raycast.macos raycastAlternativeEscape -bool false
defaults write com.raycast.macos keepWindowVisibleOnResignKey -bool false
defaults write com.raycast.macos showFavoritesInCompactMode -bool false
defaults write com.raycast.macos navigationCommandStyleIdentifierKey -string "macos"
defaults write com.raycast.macos popToRootTimeout -int 90
defaults write com.raycast.macos useHyperKeyIcon -bool false

# Appearance / theme
defaults write com.raycast.macos raycastShouldFollowSystemAppearance -bool true
defaults write com.raycast.macos raycastCurrentThemeIdLightAppearance -string "bundled-raycast-light"
defaults write com.raycast.macos raycastCurrentThemeIdDarkAppearance -string "bundled-raycast-dark"
defaults write com.raycast.macos raycastCurrentThemeId -string "bundled-raycast-light"

showinfo "" "confirm"
