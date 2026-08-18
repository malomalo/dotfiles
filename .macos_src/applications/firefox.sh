################################################################################
## Firefox
################################################################################
showinfo "Firefox:" "note"
brew install --cask firefox

FIREFOX_PATH="/Applications/Firefox.app/Contents/Resources"
if [ -d "$FIREFOX_PATH" ]; then
    cat > "$FIREFOX_PATH/defaults/pref/autoconfig.js" << 'EOF'
pref("general.config.filename", "firefox.cfg");
pref("general.config.obscure_value", 0);
EOF

    cat > "$FIREFOX_PATH/firefox.cfg" << 'EOF'
// This line is required (Firefox ignores the first line of .cfg files)
//
pref("browser.uidensity", 1);
pref("extensions.formautofill.creditCards.enabled", false);
pref("extensions.formautofill.addresses.enabled", false);
pref("datareporting.usage.uploadEnabled", false);
pref("browser.tabs.warnOnClose", true);
EOF
fi
showinfo "" "confirm"
