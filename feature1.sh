enter_text() {
    echo "Type your text below. Type END on its own line when you are done."
> "$temp_file"
    while read -r line; do
        if [ "$line" = "END" ]; then
            break
        fi
        echo "$line" >> "$temp_file"
    done
    current_file="$temp_file"
    echo "Text saved."
}

load_file() {
    read -p "Enter the file name or path: " fname
    if [ -z "$fname" ]; then
        echo "Error: no file name entered."
    elif [ ! -f "$fname" ]; then
        echo "Error: $fname does not exist."
    elif [ ! -r "$fname" ]; then
        echo "Error: $fname cannot be read."
    else
        current_file="$fname"
        echo "File $fname loaded."
    fi
}