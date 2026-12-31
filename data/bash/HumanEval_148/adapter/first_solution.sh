#!/usr/bin/env bash

# There are eight planets in our solar system: the closest to the Sun is
# Mercury, the next one is Venus, then Earth, Mars, Jupiter, Saturn, Uranus,
# Neptune.
#
# Write a function that takes two planet names, planet1 and planet2, and prints
# all planets whose orbits are located between the orbit of planet1 and the
# orbit of planet2, sorted by the proximity to the Sun.
#
# Usage: bf PLANET1 PLANET2
#
# Arguments:
#   PLANET1, PLANET2 - planet names, as strings
# Output:
#   The planets to stdout, one per line. Prints nothing if there is no planet
#   in between, or if PLANET1 or PLANET2 is not a correct planet name.
# Returns:
#   0 in all of these cases.
#
# Examples:
#   $ bf "Jupiter" "Neptune"
#   Saturn
#   Uranus
#   $ bf "Earth" "Mercury"
#   Venus
#   $ bf "Mercury" "Uranus"
#   Venus
#   Earth
#   Mars
#   Jupiter
#   Saturn
bf() {
  local planet1=$1 planet2=$2
  local -a planets=(Mercury Venus Earth Mars Jupiter Saturn Uranus Neptune)
  local i lo=-1 hi=-1 tmp

  for i in "${!planets[@]}"; do
    if [[ ${planets[i]} == "$planet1" ]]; then lo=$i; fi
    if [[ ${planets[i]} == "$planet2" ]]; then hi=$i; fi
  done

  if (( lo < 0 || hi < 0 )); then
    return 0
  fi

  if (( lo > hi )); then
    tmp=$lo
    lo=$hi
    hi=$tmp
  fi

  for (( i = lo + 1; i < hi; i++ )); do
    printf '%s\n' "${planets[i]}"
  done
  return 0
}
