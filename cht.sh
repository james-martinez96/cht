#!/usr/bin/env bash
# Universal wrapper for cht.sh

print_help() {
    cat <<EOF
Usage: $(basename "$0") [topic] [query...]

Examples:
  $(basename "$0") python append file
  $(basename "$0") nodejs async await
  $(basename "$0") awk split
  $(basename "$0") --fzf   # pick interactively

Options:
  --fzf      Select topic interactively
  -h, --help Show this help
EOF
}

### TODO fix fzf query
### need to split "awk/:learn" to "awk :learn"
fzf_select() {
    # Fetch topics including subtopics like :learn
    full_line=$(curl -s cht.sh/:list \
        | sort -u \
        | fzf --ansi --prompt="Select topic: "
    )

    [[ -z "$full_line" ]] && return 1

    # Transform "topic/subtopic" or "topic:subtopic" into "topic subtopic" for curl
    echo "$full_line" | sed 's|[:/]| |'
}

# fzf_select() {
#     curl -s cht.sh/:list | fzf
# }

main() {
    if [[ $1 == "-h" || $1 == "--help" ]]; then
        print_help
        exit 0
    fi

    # Using fzf
    if [[ $1 == "--fzf" ]]; then
        selected=$(fzf_select) || exit 1
        # echo "FZF query"
        # echo "$selected"
        shift
    else
        selected=$1
        # echo "TOPIC"
        # echo $selected
        shift
    fi

    if [[ -z $selected ]]; then
        echo "No topic selected" >&2
        exit 1
    fi

    # If there is no sub-topic
    if [[ -z "$*" ]]; then
        result=$(curl -s "https://cht.sh/$selected")
    else
        # First try with '+'
        query_plus=$(printf "%s" "$*" | sed 's/ /+/g')
        # echo "First QUERY"
        # echo $query_plus
        result=$(curl -s "cht.sh/$selected/$query_plus")
    fi

    # If result looks empty or error, retry with spaces instead of '+'
    if [[ -z $result || $result == "Unknown topic."* ]]; then
        query_space="$*"
        # echo "Second QUERY"
        # echo $query_space
        result=$(curl -s "cht.sh/$selected~$query_space")
    fi

    echo "$result"
}

main "$@"

