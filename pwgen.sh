#!/bin/bash

# Check Packages

## Check if whiptail is installed
if [ ! command -v whiptail >/dev/null 2&>1]; then
    echo "whiptail is not installed"
    exit 1
fi

## Check if pwgen is installed
if [ ! command -v pwgen >/dev/null 2&>1]; then
    echo "pwgen is not installed"
    exit 1
fi

# Gather Options
LENGTH=$(
    whiptail --inputbox "Enter the length for your password" \
        --title "pwgen-tui" \
        0 0 \
        3>&1 1>&2 2>&3
)

STATUS=$?

if [ "$STATUS" -ne 0 ]; then
    clear
    echo "Please enter a number and try again"
    exit 1
fi

if [[ ! "$LENGTH" =~ ^[0-9]+$ ]]; then
    clear
    echo "Please enter a number and try again"
    exit 1
fi

# Generate the PW

PASSWORD=$(pwgen $LENGTH 1)

# Give the generated PW to the user

whiptail --title "pwgen-tui" \
    --msgbox "$PASSWORD" \
    --clear \
    0 0 \

echo "$PASSWORD"
