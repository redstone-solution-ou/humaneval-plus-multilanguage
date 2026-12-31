/// There are eight planets in our solar system: the closest to the Sun
/// is Mercury, the next one is Venus, then Earth, Mars, Jupiter, Saturn,
/// Uranus, Neptune.
///
/// Write a function that takes two planet names as strings, `planet1` and `planet2`.
/// The function should return an array containing all planets whose orbits are
/// located between the orbit of `planet1` and the orbit of `planet2` (both
/// excluded), sorted by the proximity to the Sun.
///
/// The function should return an empty array if `planet1` or `planet2`
/// is not a correct planet name.
///
/// Examples:
///
///     planetsBetween("Jupiter", "Neptune") // ["Saturn", "Uranus"]
///     planetsBetween("Earth", "Mercury") // ["Venus"]
///     planetsBetween("Mercury", "Uranus") // ["Venus", "Earth", "Mars", "Jupiter", "Saturn"]
func planetsBetween(_ planet1: String, _ planet2: String) -> [String] {
    let planets = ["Mercury", "Venus", "Earth", "Mars", "Jupiter", "Saturn", "Uranus", "Neptune"]
    guard let first = planets.firstIndex(of: planet1),
          let second = planets.firstIndex(of: planet2),
          first != second
    else {
        return []
    }
    let lower = min(first, second)
    let upper = max(first, second)
    return Array(planets[(lower + 1)..<upper])
}
