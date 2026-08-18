###############################################################################
# Time Machine                                                                #
###############################################################################
showinfo "Configuring Time Machine:" "note"

# Prevent Time Machine from prompting to use new hard drives as backup volume
defaults write com.apple.TimeMachine "DoNotOfferNewDisksForBackup" -bool true

# Enable Time Mahcine
# https://superuser.com/questions/1445618/disable-time-machine-on-a-mac-tmutil-disable-doesnt-work
# sudo tmutil stopbackup
# sudo tmutil disable
# sudo tmutil deletelocalsnapshots

showinfo "" "confirm"
