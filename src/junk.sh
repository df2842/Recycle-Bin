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

h_flag=0
l_flag=0
p_flag=0
flag_multiplicity=0
only_flags=1

while getopts ":hlp" opt; do
  case $opt in
    h) h_flag=1 ;;
    l) l_flag=1 ;;
    p) p_flag=1 ;;
    \?)
      echo "Error: Unknown option '-$OPTARG'." >&2
      echo -e "$usage" >&2
      exit 1
      ;;
  esac
done

if [ $# -eq 0 ]; then
  echo -e "$usage" >&2
  exit 1
fi

for arg in "$@"; do
  if [[ $arg != -* ]]; then
    only_flags=0
    break
  fi
done

flag_multiplicity=$(( h_flag + l_flag + p_flag ))
if [ $flag_multiplicity -gt 1 ] || [[ $flag_multiplicity -eq 1 && $only_flags -eq 0 ]]; then
  echo "Error: Too many options enabled." >&2
  echo -e "$usage" >&2
  exit 1
fi

if [ $h_flag -eq 1 ]; then
  echo -e "$usage" >&1
  exit 0
fi

mkdir -p "$junk"

if [ $l_flag -eq 1 ]; then
  echo -e "$(ls -lAF "$junk")" >&1
  exit 0
fi

if [ $p_flag -eq 1 ]; then
  rm -rf "${junk:?}/"* "${junk:?}/".* 2> /dev/null
  exit 0
fi

for arg in "$@"; do
  if [ ! -d "$arg" ] && [ ! -f "$arg" ]; then
    echo "Warning: '$arg' not found" >&1
  else
    mv "$arg" "$junk"
  fi
done

exit 0
