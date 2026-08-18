###############################################################################
# General                                                                     #
###############################################################################
showinfo "Configuring System:" "note"

# Restart automatically on power loss
showinfo "Enabling automatic restart on power loss:" "note"
sudo pmset -a autorestart 1
showinfo "" "confirm"

# Restart automatically if the computer freezes (Error:-99 can be ignored)
showinfo "Enabling automatic restart on system freezes:" "note"
sudo systemsetup -setrestartfreeze on
showinfo "" "confirm"

# Disable Sudden Motion Sensor; not useful for SSDs
sudo pmset -a sms 0

# Disable audio feedback when volume is changed
defaults write com.apple.sound.beep.feedback -bool false

# Set standby delay to 24 hours (default is 1 hour)
sudo pmset -a standbydelay 86400

# Disable the sound effects on boot
showinfo "Disabling the iconic Startup Chime:" "note"
sudo nvram SystemAudioVolume=" "
sudo nvram StartupMute=%01
showinfo "" "confirm"

# Disable Resume system-wide
defaults write com.apple.systempreferences NSQuitAlwaysKeepsWindows -bool false

# Disable automatic termination of inactive apps
defaults write NSGlobalDomain NSDisableAutomaticTermination -bool true

# Set Alert Dialogs to Legacy Horizontal Layout
defaults write -g NSAlertMetricsGatheringEnabled -bool false
# To Disable (Default): defaults delete -g NSAlertMetricsGatheringEnabled
