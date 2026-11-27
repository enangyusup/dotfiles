#!/bin/bash
zscroll -l 30 \
        --delay 0.3 \
        --scroll-padding "  |  " \
        --match-command "mpc status" \
        --match-text "playing" "--scroll 1" \
        --match-text "paused" "--scroll 0" \
        --update-check true "mpc current -f '%artist% - %title%'" &
wait

