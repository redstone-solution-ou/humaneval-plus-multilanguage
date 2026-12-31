#!/usr/bin/env bash

# Print the non-negative decimal integer $1 plus one, for any number of digits.
_increment() {
  local n=0$1 nines head
  nines=${n##*[!9]}
  head=${n%"$nines"}
  printf '%s\n' "${head%?}$(( ${head: -1} + 1 ))${nines//9/0}"
}

# Usage: closest_integer VALUE
#
# Print to stdout the integer closest to VALUE, a word that represents a
# decimal number (with an optional sign, fraction and exponent). If the number
# is equidistant from two integers, round it away from zero.
#
# VALUE and the result can have more digits than a 64-bit integer or a double
# can hold: the result is exact, in plain decimal digits, with no leading
# zeros and no "-0".
#
# Examples:
#   closest_integer "10"      # prints 10
#   closest_integer "15.3"    # prints 15
#
# Note:
#   Rounding away from zero means that if the given number is equidistant from
#   two integers, the one to print is the one that is the farthest from zero.
#   For example, closest_integer "14.5" prints 15 and closest_integer "-14.5"
#   prints -15.
closest_integer() {
  local value=${1//[[:space:]]/} sign='' int frac='' exp='' shift_by digit

  [[ $value == -* ]] && sign=-
  value=${value#[+-]}

  if [[ $value == *[eE]* ]]; then
    exp=${value#*[eE]}
    value=${value%%[eE]*}
  fi

  int=${value%%.*}
  [[ $value == *.* ]] && frac=${value#*.}

  # Move the decimal point by the exponent.
  if [[ -n $exp ]]; then
    shift_by=${exp#[+-]}
    shift_by=$(( 10#$shift_by ))
    while (( shift_by > 0 )); do
      if [[ $exp == -* ]]; then
        digit=0
        [[ -n $int ]] && digit=${int: -1}
        frac=$digit$frac
        int=${int%?}
      else
        digit=${frac:0:1}
        int+=${digit:-0}
        frac=${frac:1}
      fi
      (( shift_by-- ))
    done
  fi

  # The first digit of the fraction decides the rounding of the magnitude.
  [[ $frac == [5-9]* ]] && int=$(_increment "$int")

  # Remove the leading zeros.
  int=${int#"${int%%[!0]*}"}
  if [[ -z $int ]]; then
    int=0
    sign=''
  fi

  printf '%s\n' "$sign$int"
}
