private val PLANETS = listOf(
    "Mercury", "Venus", "Earth", "Mars", "Jupiter", "Saturn", "Uranus", "Neptune",
)

/**
 * There are eight planets in our solar system: the closest to the Sun is Mercury,
 * the next one is Venus, then Earth, Mars, Jupiter, Saturn, Uranus, Neptune.
 *
 * Returns a list of all planets whose orbits are located strictly between the orbit
 * of [planet1] and the orbit of [planet2], sorted by their proximity to the Sun.
 * The two planets can be given in either order.
 *
 * Returns an empty list if [planet1] or [planet2] is not a correct planet name.
 * Names are case-sensitive and must be written exactly as above.
 *
 * Examples:
 * ```
 * planetsBetween("Jupiter", "Neptune") == listOf("Saturn", "Uranus")
 * planetsBetween("Earth", "Mercury") == listOf("Venus")
 * planetsBetween("Mercury", "Uranus") == listOf("Venus", "Earth", "Mars", "Jupiter", "Saturn")
 * ```
 */
fun planetsBetween(planet1: String, planet2: String): List<String> {
    val index1 = PLANETS.indexOf(planet1)
    val index2 = PLANETS.indexOf(planet2)
    if (index1 == -1 || index2 == -1 || index1 == index2) return emptyList()
    return PLANETS.subList(minOf(index1, index2) + 1, maxOf(index1, index2))
}
