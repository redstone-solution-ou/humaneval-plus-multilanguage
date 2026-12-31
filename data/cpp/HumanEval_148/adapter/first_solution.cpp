#include <algorithm>
#include <array>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>

/// There are eight planets in our solar system: the closest to the Sun is
/// Mercury, the next one is Venus, then Earth, Mars, Jupiter, Saturn, Uranus,
/// Neptune.
///
/// Takes two planet names, `planet1` and `planet2`, and returns a vector
/// containing all planets whose orbits are located between the orbit of
/// `planet1` and the orbit of `planet2`, sorted by proximity to the Sun.
///
/// Returns an empty vector if `planet1` or `planet2` is not a correct planet
/// name.
///
/// Examples:
///   bf("Jupiter", "Neptune")  // returns {"Saturn", "Uranus"}
///   bf("Earth", "Mercury")    // returns {"Venus"}
///   bf("Mercury", "Uranus")   // returns {"Venus", "Earth", "Mars", "Jupiter", "Saturn"}
std::vector<std::string> bf(const std::string& planet1, const std::string& planet2) {
    static const std::array<std::string, 8> planets = {
        "Mercury", "Venus", "Earth", "Mars",
        "Jupiter", "Saturn", "Uranus", "Neptune"};

    auto first = std::find(planets.begin(), planets.end(), planet1);
    auto last = std::find(planets.begin(), planets.end(), planet2);
    if (first == planets.end() || last == planets.end() || first == last) {
        return {};
    }
    if (last < first) {
        std::swap(first, last);
    }
    return std::vector<std::string>(first + 1, last);
}
