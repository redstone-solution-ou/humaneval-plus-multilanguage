#include <algorithm>
#include <cstdint>
#include <stdexcept>
#include <vector>

/// You're a hungry rabbit, and you have already eaten a certain number of
/// carrots, but now you need to eat more carrots to complete the day's meals.
///
/// Returns a vector of exactly two elements:
///   { total number of eaten carrots after your meals,
///     number of carrots left after your meals }
///
/// If there are not enough remaining carrots, you will eat all the remaining
/// carrots, but will still be hungry.
///
/// Examples:
///   eat(5, 6, 10)  returns {11, 4}
///   eat(4, 8, 9)   returns {12, 1}
///   eat(1, 10, 10) returns {11, 0}
///   eat(2, 11, 5)  returns {7, 0}
///
/// @param number    the number of carrots that you have already eaten
/// @param need      the number of carrots that you still need to eat
/// @param remaining the number of carrots that remain in stock
///
/// Constraints:
///   0 <= number <= 1000
///   0 <= need <= 1000
///   0 <= remaining <= 1000
///
/// Have fun :)
std::vector<std::int64_t> eat(std::int64_t number, std::int64_t need, std::int64_t remaining) {
    const std::int64_t eaten = std::min(need, remaining);
    return {number + eaten, remaining - eaten};
}
