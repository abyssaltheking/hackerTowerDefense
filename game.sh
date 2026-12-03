#!/bin/bash
clear

# yoinked from https://www.geeksforgeeks.org/linux-unix/how-to-change-the-output-color-of-echo-in-linux/
BLACK='\033[0;30m'
RED='\033[0;31m'
LIGHT_RED='\033[1;31m'
GREEN='\033[0;32m'
LIGHT_GREEN='\033[1;32m'
ORANGE='\033[0;33m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
LIGHT_BLUE='\033[0;34m'
PURPLE='\033[0;35m'
LIGHT_PURPLE='\033[1;35m'
CYAN='\033[0;36m'
LIGHT_CYAN='\033[1;36m'
DARK_GRAY='\033[1;30m'
LIGHT_GRAY='\033[0;37m'
WHITE='\033[1;37m'

firstTime=1

# update loop
# intentionally didnt define gameStart here to make it infinite, we break out when "quit" is typed
while [[ $gameStart -eq 0 ]]; do
    clear

    echo -e "${BLUE}why yes we're ${WHITE}sophisticated${BLUE} now, type ${WHITE}\"quit\"${BLUE} to quit"
    firstTime=0

    echo -e -n "${WHITE}"
    read response
    if [[ $response == "run" ]]; then
        for i in {1..25}; do
            clear
            echo -e "${ORANGE}$i steps"
            sleep 0.25
        done
    fi

    if [[ $response == "quit" ]]; then
        break
    fi
done