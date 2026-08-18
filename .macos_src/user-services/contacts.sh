###############################################################################
# Contacts / Address Book                                                     #
###############################################################################
showinfo "Configuring Address Book:" "note"

# Use real names for Contacts (instead of Nicknames)
defaults write NSGlobalDomain "NSPersonNameDefaultShouldPreferNicknamesPreference" -bool FALSE

showinfo "" "confirm"