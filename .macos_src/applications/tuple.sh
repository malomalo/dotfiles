################################################################################
## Tuple
################################################################################
showinfo "Tuple:" "note"
brew install --cask tuple
defaults write app.tuple.app alwaysShowDockIcon -int 0
defaults write app.tuple.app callFeedback -int 0
defaults write app.tuple.app reportStats -int 0
defaults write app.tuple.app startCallsMuted -int 1
defaults write app.tuple.app notifySpeakingWhileMuted -int 0
showinfo "" "confirm"
