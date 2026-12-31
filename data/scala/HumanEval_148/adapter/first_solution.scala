object Solution {

  private val planets: List[String] =
    List("Mercury", "Venus", "Earth", "Mars", "Jupiter", "Saturn", "Uranus", "Neptune")

  /** There are eight planets in our solar system: the closest to the Sun is
    * Mercury, the next one is Venus, then Earth, Mars, Jupiter, Saturn, Uranus,
    * Neptune.
    *
    * Returns all planets whose orbits are located strictly between the orbit of
    * `planet1` and the orbit of `planet2`, sorted by their proximity to the Sun
    * (closest first). The two planets can be given in either order.
    *
    * Returns an empty list if `planet1` or `planet2` is not a correct planet
    * name.
    *
    * Examples:
    * {{{
    * planetsBetween("Jupiter", "Neptune") // List("Saturn", "Uranus")
    * planetsBetween("Earth", "Mercury")   // List("Venus")
    * planetsBetween("Mercury", "Uranus")  // List("Venus", "Earth", "Mars", "Jupiter", "Saturn")
    * }}}
    *
    * @param planet1 the name of the first planet
    * @param planet2 the name of the second planet
    * @return the names of the planets between the two orbits
    */
  def planetsBetween(planet1: String, planet2: String): List[String] = {
    val i = planets.indexOf(planet1)
    val j = planets.indexOf(planet2)
    if (i < 0 || j < 0) Nil
    else planets.slice(math.min(i, j) + 1, math.max(i, j))
  }
}
