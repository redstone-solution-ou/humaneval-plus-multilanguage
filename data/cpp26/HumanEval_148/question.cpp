#include <algorithm>
#include <array>
#include <stdexcept>
#include <string>
#include <string_view>
#include <utility>
#include <vector>

/// There are eight planets in our solar system: the closest to the Sun
/// is Mercury, the next one is Venus, then Earth, Mars, Jupiter, Saturn,
/// Uranus, Neptune.
///
/// Write a function that takes two planet names as strings `planet1` and
/// `planet2`. The function should return a vector containing all planets whose
/// orbits are located between the orbit of `planet1` and the orbit of
/// `planet2`, sorted by the proximity to the sun.
///
/// The function should return an empty vector if `planet1` or `planet2`
/// are not correct planet names.
///
/// Examples:
///   bf("Jupiter", "Neptune")  // returns {"Saturn", "Uranus"}
///   bf("Earth", "Mercury")    // returns {"Venus"}
///   bf("Mercury", "Uranus")   // returns {"Venus", "Earth", "Mars", "Jupiter", "Saturn"}
std::vector<std::string> bf(std::string_view planet1, std::string_view planet2) {
    throw std::logic_error("not implemented");
}
