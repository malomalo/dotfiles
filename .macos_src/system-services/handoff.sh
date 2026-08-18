https://github.com/kdeldycke/dotfiles/blob/main/macos-config.sh

set -Eeuxo pipefail

###############################################################################
# iCloud                                                                      #
###############################################################################
# 
# Allow Handoff between this Mac and your iCloud devices
defaults -currentHost write com.apple.coreservices.useractivityd "ActivityAdvertisingAllowed" -bool false
defaults -currentHost write com.apple.coreservices.useractivityd "ActivityReceivingAllowed" -bool false