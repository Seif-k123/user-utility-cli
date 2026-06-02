#!/bin/bash

source /opt/user-utility/user_functions.sh

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

while true
do
    echo "============================"
    echo "   USER UTILITY TOOL"
    echo "============================"

    echo "1) Add User"
    echo "2) Delete User"
    echo "3) List Users"
    echo "4) Last User Added"
    echo "5) Exit"

    read -p "Enter choice: " choice

    # validation
    if ! [[ "$choice" =~ ^[1-5]$ ]]; then
        echo -e "${RED}Invalid input! Please enter 1-5${NC}"
        continue
    fi

    if [ "$choice" -eq 1 ]; then
        add_user

    elif [ "$choice" -eq 2 ]; then
        delete_user

    elif [ "$choice" -eq 3 ]; then
        list_user

    elif [ "$choice" -eq 4 ]; then
        last_user_added

    elif [ "$choice" -eq 5 ]; then
        echo -e "\n${GREEN}Exiting... Goodbye 👋${NC}"
        exit
    fi

    echo
    read -n 1 -s -p "Press any key to continue or 5 to exit: " next

    if [ "$next" == "5" ]; then
        echo -e "\n${RED}Exiting...${NC}"
        exit
    fi

    echo
done
