#!/usr/bin/env bash

# List your layouts here, in the order you want to toggle through:
layouts=("us" "hr")

# Get the current layout
current=$(swaymsg -t get_inputs | jq -r '.[] | select(.type=="keyboard") | .xkb_active_layout_name' | head -n 1)

# Extract short code (like "us" from "English (US)")
case "$current" in
    *"US"*) current_code="us" ;;
    *"Croatian"*) current_code="hr" ;;
    *"German"*) current_code="de" ;;
    *"French"*) current_code="fr" ;;
    *) current_code="?" ;;
esac

# If script was called with "click", change layout
if [[ $1 == "click" ]]; then
    # Find index of current layout
    for i in "${!layouts[@]}"; do
        if [[ "${layouts[$i]}" == "$current_code" ]]; then
            next_index=$(( (i + 1) % ${#layouts[@]} ))
            swaymsg input type:keyboard xkb_layout "${layouts[$next_index]}" > /dev/null
            exit 0
        fi
    done
fi

# Output for swaybar
echo "$current_code"

