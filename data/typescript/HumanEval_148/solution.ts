const PLANETS: readonly string[] = [
  "Mercury",
  "Venus",
  "Earth",
  "Mars",
  "Jupiter",
  "Saturn",
  "Uranus",
  "Neptune",
];

/**
 * There are eight planets in our solar system: the closest to the Sun
 * is Mercury, the next one is Venus, then Earth, Mars, Jupiter, Saturn,
 * Uranus, Neptune.
 *
 * Takes two planet names, `planet1` and `planet2`, and returns an array
 * containing all planets whose orbits are located between the orbit of
 * `planet1` and the orbit of `planet2`, sorted by their proximity to the Sun.
 *
 * Returns an empty array if `planet1` or `planet2` is not a correct
 * planet name.
 *
 * @example
 * bf("Jupiter", "Neptune"); // ["Saturn", "Uranus"]
 * bf("Earth", "Mercury"); // ["Venus"]
 * bf("Mercury", "Uranus"); // ["Venus", "Earth", "Mars", "Jupiter", "Saturn"]
 */
export function bf(planet1: string, planet2: string): string[] {
  const index1 = PLANETS.indexOf(planet1);
  const index2 = PLANETS.indexOf(planet2);
  if (index1 === -1 || index2 === -1) {
    return [];
  }
  return PLANETS.slice(Math.min(index1, index2) + 1, Math.max(index1, index2));
}
