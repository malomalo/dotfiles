###############################################################################
# FileVault                                                                   #
###############################################################################
showinfo "Enabling FileVault:" "note"

if [ "$(fdesetup isactive)" = "true" ]; then
	showinfo "FileVault is already enabled." "notice"
else
	sudo fdesetup enable $(id -un)
fi

showinfo "" "confirm"
