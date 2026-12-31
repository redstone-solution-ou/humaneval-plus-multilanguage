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
  echo "not implemented" >&2; return 1
}
