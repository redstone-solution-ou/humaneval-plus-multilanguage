PLANETS = %w[Mercury Venus Earth Mars Jupiter Saturn Uranus Neptune].freeze

# There are eight planets in our solar system: the closest to the Sun is
# Mercury, the next one is Venus, then Earth, Mars, Jupiter, Saturn, Uranus,
# Neptune.
#
# Returns an array of all the planets whose orbits are located between the
# orbit of +planet1+ and the orbit of +planet2+ (both excluded), sorted by
# their proximity to the Sun. The two planets can be given in any order.
#
# Returns an empty array if +planet1+ or +planet2+ is not a correct planet name.
#
# @param planet1 [String] the name of the first planet
# @param planet2 [String] the name of the second planet
# @return [Array<String>] the names of the planets between the two orbits
#
# @example
#   planets_between("Jupiter", "Neptune") # => ["Saturn", "Uranus"]
#   planets_between("Earth", "Mercury")   # => ["Venus"]
#   planets_between("Mercury", "Uranus")  # => ["Venus", "Earth", "Mars", "Jupiter", "Saturn"]
def planets_between(planet1, planet2)
  index1 = PLANETS.index(planet1)
  index2 = PLANETS.index(planet2)
  return [] if index1.nil? || index2.nil?

  first, last = [index1, index2].minmax
  PLANETS[(first + 1)...last]
end
