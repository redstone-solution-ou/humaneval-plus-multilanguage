/**
 * There are eight planets in our solar system: the closest to the Sun is
 * Mercury, the next one is Venus, then Earth, Mars, Jupiter, Saturn, Uranus,
 * Neptune.
 *
 * Given two planet names, returns an array of all the planets whose orbits are
 * located between the orbit of `planet1` and the orbit of `planet2` (both
 * excluded), sorted by proximity to the Sun.
 *
 * Returns an empty array if `planet1` or `planet2` is not a correct planet
 * name.
 *
 * @example
 * planetsBetween("Jupiter", "Neptune"); // ["Saturn", "Uranus"]
 * planetsBetween("Earth", "Mercury"); // ["Venus"]
 * planetsBetween("Mercury", "Uranus"); // ["Venus", "Earth", "Mars", "Jupiter", "Saturn"]
 *
 * @param {string} planet1 - The name of the first planet.
 * @param {string} planet2 - The name of the second planet.
 * @returns {string[]} The planets strictly between the two orbits.
 */
export function planetsBetween(planet1, planet2) {
  throw new Error("not implemented");
}
