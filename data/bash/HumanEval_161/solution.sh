#!/usr/bin/env bash

# Letters whose swapped case is more than one character.
declare -gA _SPECIAL_CASE=(
  [$'\u00DF']='SS' [$'\u0130']=$'i\u0307' [$'\u0149']=$'\u02BCN'
  [$'\u01F0']=$'J\u030C' [$'\u0390']=$'\u0399\u0308\u0301'
  [$'\u03B0']=$'\u03A5\u0308\u0301' [$'\u0587']=$'\u0535\u0552'
  [$'\u1E96']=$'H\u0331' [$'\u1E97']=$'T\u0308' [$'\u1E98']=$'W\u030A'
  [$'\u1E99']=$'Y\u030A' [$'\u1E9A']=$'A\u02BE'
  [$'\u1F50']=$'\u03A5\u0313' [$'\u1F52']=$'\u03A5\u0313\u0300'
  [$'\u1F54']=$'\u03A5\u0313\u0301' [$'\u1F56']=$'\u03A5\u0313\u0342'
  [$'\u1F80']=$'\u1F08\u0399' [$'\u1F81']=$'\u1F09\u0399'
  [$'\u1F82']=$'\u1F0A\u0399' [$'\u1F83']=$'\u1F0B\u0399'
  [$'\u1F84']=$'\u1F0C\u0399' [$'\u1F85']=$'\u1F0D\u0399'
  [$'\u1F86']=$'\u1F0E\u0399' [$'\u1F87']=$'\u1F0F\u0399'
  [$'\u1F90']=$'\u1F28\u0399' [$'\u1F91']=$'\u1F29\u0399'
  [$'\u1F92']=$'\u1F2A\u0399' [$'\u1F93']=$'\u1F2B\u0399'
  [$'\u1F94']=$'\u1F2C\u0399' [$'\u1F95']=$'\u1F2D\u0399'
  [$'\u1F96']=$'\u1F2E\u0399' [$'\u1F97']=$'\u1F2F\u0399'
  [$'\u1FA0']=$'\u1F68\u0399' [$'\u1FA1']=$'\u1F69\u0399'
  [$'\u1FA2']=$'\u1F6A\u0399' [$'\u1FA3']=$'\u1F6B\u0399'
  [$'\u1FA4']=$'\u1F6C\u0399' [$'\u1FA5']=$'\u1F6D\u0399'
  [$'\u1FA6']=$'\u1F6E\u0399' [$'\u1FA7']=$'\u1F6F\u0399'
  [$'\u1FB2']=$'\u1FBA\u0399' [$'\u1FB3']=$'\u0391\u0399'
  [$'\u1FB4']=$'\u0386\u0399' [$'\u1FB6']=$'\u0391\u0342'
  [$'\u1FB7']=$'\u0391\u0342\u0399'
  [$'\u1FC2']=$'\u1FCA\u0399' [$'\u1FC3']=$'\u0397\u0399'
  [$'\u1FC4']=$'\u0389\u0399' [$'\u1FC6']=$'\u0397\u0342'
  [$'\u1FC7']=$'\u0397\u0342\u0399'
  [$'\u1FD2']=$'\u0399\u0308\u0300' [$'\u1FD3']=$'\u0399\u0308\u0301'
  [$'\u1FD6']=$'\u0399\u0342' [$'\u1FD7']=$'\u0399\u0308\u0342'
  [$'\u1FE2']=$'\u03A5\u0308\u0300' [$'\u1FE3']=$'\u03A5\u0308\u0301'
  [$'\u1FE4']=$'\u03A1\u0313' [$'\u1FE6']=$'\u03A5\u0342'
  [$'\u1FE7']=$'\u03A5\u0308\u0342'
  [$'\u1FF2']=$'\u1FFA\u0399' [$'\u1FF3']=$'\u03A9\u0399'
  [$'\u1FF4']=$'\u038F\u0399' [$'\u1FF6']=$'\u03A9\u0342'
  [$'\u1FF7']=$'\u03A9\u0342\u0399'
  [$'\uFB00']='FF' [$'\uFB01']='FI' [$'\uFB02']='FL' [$'\uFB03']='FFI'
  [$'\uFB04']='FFL' [$'\uFB05']='ST' [$'\uFB06']='ST'
  [$'\uFB13']=$'\u0544\u0546' [$'\uFB14']=$'\u0544\u0535'
  [$'\uFB15']=$'\u0544\u053B' [$'\uFB16']=$'\u054E\u0546'
  [$'\uFB17']=$'\u0544\u053D'
)

# Usage: solve STRING
#
# Swap the case of every letter of STRING: a lowercase letter becomes
# uppercase and an uppercase letter becomes lowercase. Every other character
# stays as it is. If STRING contains no letters, reverse it instead.
#
# STRING is UTF-8 text (the locale is C.UTF-8). A character is a Unicode code
# point, not a byte. A letter is a character of the Unicode general category
# L, so a letter without case (for example "日") is a letter that stays as it
# is. The case mapping is the full Unicode mapping of each character by itself,
# so one letter can become several characters ("ß" becomes "SS").
#
# Writes the resulting string to stdout, followed by one newline.
#
# Examples:
#   solve "1234"    # prints: 4321
#   solve "ab"      # prints: AB
#   solve "#a@C"    # prints: #A@c
solve() {
  local s=$1 out='' cased c t i

  if ! grep -qaP '\p{L}' <<< "$s"; then
    for ((i = ${#s} - 1; i >= 0; i--)); do
      out+=${s:i:1}
    done
    printf '%s\n' "$out"
    return 0
  fi

  # The uppercase and lowercase letters that occur in the string.
  cased=$(grep -oaP '[\p{Lu}\p{Ll}]' <<< "$s")

  for ((i = 0; i < ${#s}; i++)); do
    c=${s:i:1}
    if [[ $cased == *"$c"* ]]; then
      t=${_SPECIAL_CASE[$c]-}
      if [[ -z $t ]]; then
        t=${c^}
        [[ $t == "$c" ]] && t=${c,}
      fi
      c=$t
    fi
    out+=$c
  done
  printf '%s\n' "$out"
}
