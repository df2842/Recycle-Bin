#!/usr/bin/env bash

usage=$( cat << EOF
Usage: $(basename "$0") [-hlp] [list of files]
    -h: Display help.
    -l: List junked files.
    -p: Purge all files.
    [list of files] with no other arguments to junk those files.
EOF
)
readonly junk="$HOME/.junk"

flag_count=0
h_flag=false
l_flag=false
p_flag=false

