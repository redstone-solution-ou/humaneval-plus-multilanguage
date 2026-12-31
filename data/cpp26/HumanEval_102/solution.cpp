#include <cstdint>
#include <stdexcept>

/// Returns the biggest even integer in the inclusive range [x, y], where
/// x and y are two positive numbers. If there is no such number, returns -1.
///
/// Examples:
///   choose_num(12, 15) == 14
///   choose_num(13, 12) == -1
std::int64_t choose_num(std::int64_t x, std::int64_t y) {
    const std::int64_t candidate = y % 2 == 0 ? y : y - 1;
    return candidate >= x ? candidate : -1;
}
