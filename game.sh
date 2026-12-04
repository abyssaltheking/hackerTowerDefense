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

TEST_MAP1=("#" "+" "#" "#" "#" "#" "#" "#" "#" "#")
TEST_MAP2=("#" "." "#" "." "." "." "#" "." "." ".")
TEST_MAP3=("#" "." "#" "." "#" "." "#" "." "#" "#")
TEST_MAP4=("#" "." "#" "." "#" "." "#" "." "#" "#")
TEST_MAP5=("#" "." "#" "." "#" "." "#" "." "#" "#")
TEST_MAP6=("#" "." "#" "." "#" "." "#" "." "#" "#")
TEST_MAP7=("#" "." "#" "." "#" "." "#" "." "#" "#")
TEST_MAP8=("#" "." "#" "." "#" "." "#" "." "#" "#")
TEST_MAP9=("#" "." "." "." "#" "." "." "." "#" "#")
TEST_MAP10=("#" "#" "#" "#" "#" "#" "#" "#" "#" "#")
TEST_MAP_WIDTH=10
TEST_MAP_HEIGHT=10

mainMenu=1
gameTime=0

selectedMap="test"
map=0
mapWidth=0
mapHeight=0

loadMap() {
    case $selectedMap in
        "test")
            mapWidth=$TEST_MAP_WIDTH
            mapHeight=$TEST_MAP_HEIGHT

            for ((y=1;y<=$mapHeight;y++)) do
                for ((x=1;x<=$mapWidth;x++)) do
                    map[$x,$y]="${$TEST_MAP$y[$x]}"
                done
            done
            ;;
    esac

    for ((y=1;y<=$mapHeight;y++)) do
        for ((x=1;x<=$mapWidth;x++)) do
            echo -n "${map[$x,$y]}"
        done
        echo ""
    done
}

# update loop
# intentionally didnt define gameStart here to make it infinite, instead we break out when "quit" is typed
while [[ $gameStart -eq 0 ]]; do
    clear

    if [[ $mainMenu -eq 1 ]] then    
        echo -e "${GREEN}welcome to hackerTowerDefense"
        echo "-------------------------------"
        echo -e "${YELLOW}yeah i couldnt come up with a better name :P"
        echo ""
        echo -e "${CYAN}below is a list of commands"
        echo -e "${RED}game - tests game"
        echo -e "${LIGHT_RED}quit - quits the game"
        echo -e -n "${WHITE}"
    
        read response

        if [[ $response == "game" ]]; then
            mainMenu=0
            gameTime=1
            continue
        fi

        if [[ $response == "quit" ]]; then
            break
        fi
    fi
    
    if [[ $gameTime -eq 1 ]] then
        echo -e "${LIGHT_RED}evil menu >:>"
        echo -e "${RED}all the evil stuffs happen here"
        echo ""
        echo -e "${WHITE}you can type \"b\" to go back to the main menu"

        loadMap

        read response

        if [[ $response == "b" ]] then
            mainMenu=1
            gameTime=0
            continue
        fi
    fi
done