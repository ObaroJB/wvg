check_text() {
    if [ -z "$current_file" ]; then
        echo "No text loaded yet. Pick option 1 or 2 first."
        return 1
    fi
    return 0
}

count_words() {
    check_text || return
    words=$(wc -w < "$current_file" | tr -d ' ')
    echo "Total words: $words"
}

count_chars() {
    check_text || return
    chars=$(wc -m < "$current_file" | tr -d ' ')
    echo "Total characters: $chars"
}

count_lines() {
    check_text || return
    lines=$(wc -l < "$current_file" | tr -d ' ')
    echo "Total lines: $lines"
}

show_all() {
    check_text || return
    echo "----- Results -----"
    count_words
    count_chars
    count_lines
    echo "-------------------"
}