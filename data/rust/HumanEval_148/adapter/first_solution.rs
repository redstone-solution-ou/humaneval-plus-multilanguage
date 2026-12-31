const PLANETS: [&str; 8] = [
    "Mercury", "Venus", "Earth", "Mars", "Jupiter", "Saturn", "Uranus", "Neptune",
];

fn orbit_index(name: &str) -> Option<usize> {
    PLANETS.iter().position(|&planet| planet == name)
}

/// There are eight planets in our solar system: the closest to the Sun is
/// Mercury, the next one is Venus, then Earth, Mars, Jupiter, Saturn,
/// Uranus, Neptune.
///
/// Takes two planet names, `planet1` and `planet2`, and returns a vector
/// containing all planets whose orbits are located between the orbit of
/// `planet1` and the orbit of `planet2`, sorted by their proximity to the Sun.
///
/// Returns an empty vector if `planet1` or `planet2` is not a correct planet
/// name.
///
/// # Examples
///
/// ```
/// assert_eq!(bf("Jupiter", "Neptune"), vec!["Saturn", "Uranus"]);
/// assert_eq!(bf("Earth", "Mercury"), vec!["Venus"]);
/// assert_eq!(
///     bf("Mercury", "Uranus"),
///     vec!["Venus", "Earth", "Mars", "Jupiter", "Saturn"]
/// );
/// ```
pub fn bf(planet1: &str, planet2: &str) -> Vec<&'static str> {
    let (Some(a), Some(b)) = (orbit_index(planet1), orbit_index(planet2)) else {
        return Vec::new();
    };
    // Skip the inner planet itself; the outer one is excluded by the range.
    PLANETS[a.min(b)..a.max(b)].iter().skip(1).copied().collect()
}
