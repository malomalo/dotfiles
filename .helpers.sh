#!/usr/bin/env bash

# echo a string to the CLI
function showinfo(){
    # Define font style
    local REGULAR=$(tput sgr0)
    local BOLD=$(tput bold)
    # Define colors
    local NOCOLOR='\033[0m'
    local GREEN='\033[0;32m'
    local BLUE='\033[0;34m'
    local RED='\033[0;31m'
    local YELLOW='\033[1;33m'
    local GRAY='\033[1;30m'

    # Check if 2nd Parameter is passed
    if [ -n "$2" ]; then
        case "$2" in
            note) echout="\n$1";;
            shout) echout="\n\n${BLUE}$1\n------------------------------${NOCOLOR}";;
            confirm) echout="$1...${GREEN}done ✅${NOCOLOR}\n";;
            error) echout="\n❌ ${RED}$1${NOCOLOR}\n";;
            notice) echout="\n💡 ${YELLOW}$1${NOCOLOR}\n";;
            blank) echout="";;
            green) echout="${GREEN}$1";;
            red) echout="${RED}$1";;
            *) echout="$1";;
        esac
    else
        echout="$1"
    fi
    echo -e "$echout"
}
export -f showinfo

# Check if Mac is portable (MacBook, MacBook Air, MacBook Pro).
# macOS-only: relies on `system_profiler`. Only call this from macOS scripts.
function ifMacBook(){
    if system_profiler -detailLevel mini SPHardwareDataType | grep -q Book; then
        return 0 # true
    else
        return 1 # false
    fi
}
export -f ifMacBook
