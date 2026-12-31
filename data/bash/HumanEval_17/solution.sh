#!/usr/bin/env bash

# Usage: parse_music MUSIC_STRING
#
# MUSIC_STRING is a string representing musical notes in a special ASCII
# format, with the notes separated by spaces. Parse this string and write to
# stdout how many beats each note lasts, as integers on one line, separated by
# single spaces. For an empty string, write an empty line.
#
# Here is a legend:
#   'o'  - whole note, lasts four beats
#   'o|' - half note, lasts two beats
#   '.|' - quarter note, lasts one beat
#
# Returns 0 on success.
#
# Example:
#   $ parse_music 'o o| .| o| o| .| .| .| .| o o'
#   4 2 1 2 2 1 1 1 1 4 4
parse_music() {
  local -a notes=() beats=()
  local note
  read -r -d '' -a notes <<< "$1"
  for note in "${notes[@]}"; do
    case $note in
      'o') beats+=(4) ;;
      'o|') beats+=(2) ;;
      '.|') beats+=(1) ;;
    esac
  done
  printf '%s\n' "${beats[*]}"
}
