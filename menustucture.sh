#!/bin/bash

dir=$(dirname "$0")
source "$dir/feature1.sh"
source "$dir/feature2.sh"

current_file=""
temp_file=$(mktemp)

trap 'rm -f "$temp_file"' EXIT

show_usage() {
    echo "Usage: $0 [filename]"
    echo "  filename   text file to load at startup"
    echo "  -h         show this help message"
}

show_menu() {
    clear
    echo "================================"
    echo "        WORD COUNTER MENU"
    echo "================================"
    if [ -z "$current_file" ]; then
        echo "Current text: none loaded"
    elif [ "$current_file" = "$temp_file" ]; then
        echo "Current text: typed manually"
    else
        echo "Current text: $current_file"
    fi
    echo "--------------------------------"
    echo "1. Enter text manually"
    echo "2. Read text from a file"
    echo "3. Count words"
    echo "4. Count characters"
    echo "5. Count lines"
    echo "6. Display all counting results"
    echo "7. Exit the program"
    echo "================================"
}

if [ $# -gt 1 ]; then
    echo "Error: too many arguments."
    show_usage
    exit 1
fi

if [ "$1" = "-h" ] || [ "$1" = "--help" ]; then
    show_usage
    exit 0
fi

if [ $# -eq 1 ]; then
    if [ -f "$1" ] && [ -r "$1" ]; then
        current_file="$1"
    else
        echo "Error: cannot read file $1"
        exit 1
    fi
fi

while true; do
    show_menu
    read -p "Enter your choice (1-7): " choice
    echo

    case $choice in
        1) enter_text ;;
        2) load_file ;;
        3) count_words ;;
        4) count_chars ;;
        5) count_lines ;;
        6) show_all ;;
        7)
            echo "Thanks for using Word Counter. Goodbye!"
            exit 0
            ;;
        *)
            echo "Invalid option. Enter a number from 1 to 7."
            ;;
    esac

    echo
    read -p "Press Enter to continue..."
done