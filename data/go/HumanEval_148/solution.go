package solution

import "slices"

// Bf returns the planets whose orbits are located between the orbit of planet1
// and the orbit of planet2, sorted by their proximity to the Sun.
//
// There are eight planets in our solar system: the closest to the Sun is
// Mercury, the next one is Venus, then Earth, Mars, Jupiter, Saturn, Uranus,
// Neptune.
//
// The two planets themselves are not part of the result, and they can be given
// in either order. Bf returns an empty slice if planet1 or planet2 is not a
// correct planet name.
//
// Examples:
//
//	Bf("Jupiter", "Neptune") // []string{"Saturn", "Uranus"}
//	Bf("Earth", "Mercury")   // []string{"Venus"}
//	Bf("Mercury", "Uranus")  // []string{"Venus", "Earth", "Mars", "Jupiter", "Saturn"}
func Bf(planet1, planet2 string) []string {
	planets := []string{
		"Mercury", "Venus", "Earth", "Mars",
		"Jupiter", "Saturn", "Uranus", "Neptune",
	}
	i := slices.Index(planets, planet1)
	j := slices.Index(planets, planet2)
	if i < 0 || j < 0 || i == j {
		return []string{}
	}
	if i > j {
		i, j = j, i
	}
	return planets[i+1 : j]
}
