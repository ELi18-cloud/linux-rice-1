#!/usr/bin/env bash

prev_id=""

swaymsg -m -t subscribe '["window"]' | while IFS= read -r event; do
    change=$(printf '%s' "$event" | jq -r '.change // empty')
    if [ "$change" = "focus" ]; then
        cur_id=$(printf '%s' "$event" | jq -r '.container.id // empty')
        if [ -n "$cur_id" ] && [ "$cur_id" != "$prev_id" ]; then
            if [ -n "$prev_id" ]; then
                swaymsg "[con_id=$prev_id] opacity 0.6" >/dev/null 2>&1
            fi
            swaymsg "[con_id=$cur_id] opacity 0.8" >/dev/null 2>&1
            prev_id="$cur_id"
        fi
    fi
done
