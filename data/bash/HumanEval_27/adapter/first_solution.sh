#!/usr/bin/env bash

# Characters whose case mapping has several characters, by code point.
declare -ga _FLIP_SPECIAL=(
  [0xDF]='SS'
  [0x130]=$'i\u0307'
  [0x149]=$'\u02BCN'
  [0x1F0]=$'J\u030C'
  [0x390]=$'\u0399\u0308\u0301'
  [0x3B0]=$'\u03A5\u0308\u0301'
  [0x587]=$'\u0535\u0552'
  [0x1E96]=$'H\u0331'
  [0x1E97]=$'T\u0308'
  [0x1E98]=$'W\u030A'
  [0x1E99]=$'Y\u030A'
  [0x1E9A]=$'A\u02BE'
  [0x1F50]=$'\u03A5\u0313'
  [0x1F52]=$'\u03A5\u0313\u0300'
  [0x1F54]=$'\u03A5\u0313\u0301'
  [0x1F56]=$'\u03A5\u0313\u0342'
  [0x1F80]=$'\u1F08\u0399'
  [0x1F81]=$'\u1F09\u0399'
  [0x1F82]=$'\u1F0A\u0399'
  [0x1F83]=$'\u1F0B\u0399'
  [0x1F84]=$'\u1F0C\u0399'
  [0x1F85]=$'\u1F0D\u0399'
  [0x1F86]=$'\u1F0E\u0399'
  [0x1F87]=$'\u1F0F\u0399'
  [0x1F90]=$'\u1F28\u0399'
  [0x1F91]=$'\u1F29\u0399'
  [0x1F92]=$'\u1F2A\u0399'
  [0x1F93]=$'\u1F2B\u0399'
  [0x1F94]=$'\u1F2C\u0399'
  [0x1F95]=$'\u1F2D\u0399'
  [0x1F96]=$'\u1F2E\u0399'
  [0x1F97]=$'\u1F2F\u0399'
  [0x1FA0]=$'\u1F68\u0399'
  [0x1FA1]=$'\u1F69\u0399'
  [0x1FA2]=$'\u1F6A\u0399'
  [0x1FA3]=$'\u1F6B\u0399'
  [0x1FA4]=$'\u1F6C\u0399'
  [0x1FA5]=$'\u1F6D\u0399'
  [0x1FA6]=$'\u1F6E\u0399'
  [0x1FA7]=$'\u1F6F\u0399'
  [0x1FB2]=$'\u1FBA\u0399'
  [0x1FB3]=$'\u0391\u0399'
  [0x1FB4]=$'\u0386\u0399'
  [0x1FB6]=$'\u0391\u0342'
  [0x1FB7]=$'\u0391\u0342\u0399'
  [0x1FC2]=$'\u1FCA\u0399'
  [0x1FC3]=$'\u0397\u0399'
  [0x1FC4]=$'\u0389\u0399'
  [0x1FC6]=$'\u0397\u0342'
  [0x1FC7]=$'\u0397\u0342\u0399'
  [0x1FD2]=$'\u0399\u0308\u0300'
  [0x1FD3]=$'\u0399\u0308\u0301'
  [0x1FD6]=$'\u0399\u0342'
  [0x1FD7]=$'\u0399\u0308\u0342'
  [0x1FE2]=$'\u03A5\u0308\u0300'
  [0x1FE3]=$'\u03A5\u0308\u0301'
  [0x1FE4]=$'\u03A1\u0313'
  [0x1FE6]=$'\u03A5\u0342'
  [0x1FE7]=$'\u03A5\u0308\u0342'
  [0x1FF2]=$'\u1FFA\u0399'
  [0x1FF3]=$'\u03A9\u0399'
  [0x1FF4]=$'\u038F\u0399'
  [0x1FF6]=$'\u03A9\u0342'
  [0x1FF7]=$'\u03A9\u0342\u0399'
  [0xFB00]='FF'
  [0xFB01]='FI'
  [0xFB02]='FL'
  [0xFB03]='FFI'
  [0xFB04]='FFL'
  [0xFB05]='ST'
  [0xFB06]='ST'
  [0xFB13]=$'\u0544\u0546'
  [0xFB14]=$'\u0544\u0535'
  [0xFB15]=$'\u0544\u053B'
  [0xFB16]=$'\u054E\u0546'
  [0xFB17]=$'\u0544\u053D'
)

# Succeeds if code point $1 is a titlecase character.
_flip_is_title() {
  local -i n=$1
  (( n == 0x1C5 || n == 0x1C8 || n == 0x1CB || n == 0x1F2 ||
     (n >= 0x1F88 && n <= 0x1F8F) || (n >= 0x1F98 && n <= 0x1F9F) ||
     (n >= 0x1FA8 && n <= 0x1FAF) ||
     n == 0x1FBC || n == 0x1FCC || n == 0x1FFC ))
}

# Succeeds if character $1 is skipped when looking for the end of a word
# (apostrophes, middle dots, modifiers, combining marks, format characters).
_flip_is_ignorable() {
  local -i n
  printf -v n '%d' "'$1"
  (( n == 0x27 || n == 0x2E || n == 0x3A || n == 0x5E || n == 0x60 ||
     n == 0xA8 || n == 0xAD || n == 0xAF || n == 0xB4 || n == 0xB7 ||
     n == 0xB8 || (n >= 0x2B0 && n <= 0x36F) || n == 0x387 ||
     (n >= 0x483 && n <= 0x489) || (n >= 0x591 && n <= 0x5BD) ||
     (n >= 0x64B && n <= 0x65F) || (n >= 0x1AB0 && n <= 0x1AFF) ||
     (n >= 0x1DC0 && n <= 0x1DFF) || (n >= 0x200B && n <= 0x200F) ||
     n == 0x2018 || n == 0x2019 || n == 0x2024 || n == 0x2027 ||
     (n >= 0x202A && n <= 0x202E) || (n >= 0x2060 && n <= 0x206F) ||
     (n >= 0x20D0 && n <= 0x20F0) || (n >= 0xFE00 && n <= 0xFE0F) ||
     (n >= 0xFE20 && n <= 0xFE2F) || n == 0xFEFF ||
     (n >= 0x1F3FB && n <= 0x1F3FF) || (n >= 0xE0001 && n <= 0xE01EF) ))
}

# Succeeds if the sigma at index $2 of string $1 ends a word.
_flip_is_final_sigma() {
  local s=$1
  local -i i=$2 j
  for (( j = i - 1; j >= 0; j-- )); do
    _flip_is_ignorable "${s:j:1}" || break
  done
  (( j >= 0 )) || return 1
  [[ ${s:j:1} == [[:upper:][:lower:]] ]] || return 1
  for (( j = i + 1; j < ${#s}; j++ )); do
    _flip_is_ignorable "${s:j:1}" || break
  done
  (( j == ${#s} )) && return 0
  [[ ${s:j:1} != [[:upper:][:lower:]] ]]
}

# flip_case STRING
#
# For a given string, flip lowercase characters to uppercase and uppercase
# to lowercase.
#
# Arguments: $1 - the string (UTF-8, it can be empty)
# Output:    the flipped string on stdout, followed by a newline
#
# The locale is C.UTF-8. A character is a Unicode code point, not a byte, and
# non-ASCII letters are flipped too. The full Unicode case mappings apply:
#   - one character can become several ('ß' gives 'SS');
#   - 'Σ' gives 'ς' at the end of a word, and 'σ' elsewhere;
#   - titlecase characters (such as 'ǅ') and characters without case do not
#     change.
#
# Example:
#   $ flip_case 'Hello'
#   hELLO
flip_case() {
  local s=$1 out='' c
  local -i i n
  for (( i = 0; i < ${#s}; i++ )); do
    c=${s:i:1}
    printf -v n '%d' "'$c"
    if _flip_is_title "$n"; then
      out+=$c
    elif [[ -n ${_FLIP_SPECIAL[n]:-} ]]; then
      out+=${_FLIP_SPECIAL[n]}
    elif (( n == 0x3A3 )); then
      if _flip_is_final_sigma "$s" "$i"; then
        out+=$'\u03C2'
      else
        out+=$'\u03C3'
      fi
    elif [[ $c == [[:upper:]] ]]; then
      out+=${c,,}
    elif [[ $c == [[:lower:]] ]]; then
      out+=${c^^}
    else
      out+=$c
    fi
  done
  printf '%s\n' "$out"
}
