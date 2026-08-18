###############################################################################
# Terminal                                                                    #
###############################################################################
showinfo "Configuring Terminal:" "note"

# Use UTF-8 in Terminal.app
defaults write com.apple.Terminal "StringEncodings" -array 4

# Appearance
#defaults write com.apple.terminal "Default Window Settings" -string "Pro"
#defaults write com.apple.terminal "Startup Window Settings" -string "Pro"
#defaults write com.apple.Terminal ShowLineMarks -int 0

showinfo "" "confirm"


# # --> Terminal custom Profile-Theme
# function downloadTerminalCustomTheme(){
#     downloadFromUrl "$useCustomTerminalThemeURL" "MyCustomTheme.terminal"
#     importTerminalCustomTheme
#     setTerminalCustomThemeAsDefault
# }
# export -f downloadTerminalCustomTheme
#
# # --> Import the custom Terminal theme
# function importTerminalCustomTheme(){
#     osascript <<EOD
# tell application "Terminal"
#     activate
#     set TerminalThemeFile to (POSIX path of ((path to home folder) as text) & "Downloads/MyCustomTheme.terminal")
#     open TerminalThemeFile
#     delay 1
# end tell
# EOD
# }
# export -f importTerminalCustomTheme
#
# # Use the custom Terminal theme by default in Terminal.app
# function setTerminalCustomThemeAsDefault(){
#     defaults write com.apple.Terminal "Startup Window Settings" -string "MyCustomTheme"
#     defaults write com.apple.Terminal "Default Window Settings" -string "MyCustomTheme"
# }
# export -f setTerminalCustomThemeAsDefault
#
# if [ "$useCustomTerminalTheme" = true ]; then
#     showinfo "Installing custom Terminal Theme file:" "note"
#     downloadTerminalCustomTheme
#     showinfo "" "confirm"
# fi