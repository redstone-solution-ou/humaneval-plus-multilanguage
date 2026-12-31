#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <stdexcept>
#include <string>
#include <string_view>

/// Returns the integer closest to the number that `value` represents.
///
/// If the number is equidistant from two integers, it is rounded away from
/// zero. The result always fits in a `std::int64_t`.
///
/// Examples:
/// @code
/// closest_integer("10")    // returns 10
/// closest_integer("15.3")  // returns 15
/// @endcode
///
/// @note Rounding away from zero means that if the given number is
/// equidistant from two integers, the one to return is the one that is the
/// farthest from zero. For example, `closest_integer("14.5")` should return
/// 15 and `closest_integer("-14.5")` should return -15.
std::int64_t closest_integer(const std::string& value) {
    constexpr std::string_view blanks = " \t\n\r";
    std::string_view text = value;
    if (const auto first = text.find_first_not_of(blanks); first != std::string_view::npos) {
        text = text.substr(first, text.find_last_not_of(blanks) - first + 1);
    }

    const auto is_digit = [](char ch) { return ch >= '0' && ch <= '9'; };
    std::string_view digits = text;
    bool negative = false;
    if (!digits.empty() && (digits.front() == '+' || digits.front() == '-')) {
        negative = digits.front() == '-';
        digits.remove_prefix(1);
    }
    const auto dot = digits.find('.');
    const std::string_view whole = digits.substr(0, dot);
    const std::string_view fraction =
        dot == std::string_view::npos ? std::string_view{} : digits.substr(dot + 1);
    const bool plain = !(whole.empty() && fraction.empty()) &&
                       whole.find_first_not_of("0123456789") == std::string_view::npos &&
                       fraction.find_first_not_of("0123456789") == std::string_view::npos;
    if (!plain) {
        // Another notation (an exponent, for example): read it as a double.
        // std::round rounds ties away from zero.
        return static_cast<std::int64_t>(std::round(std::strtod(value.c_str(), nullptr)));
    }

    // The decimal digits are read exactly: a double cannot hold every 64-bit
    // integer. The fraction is at least a half when its first digit is 5 or
    // more, and a tie rounds away from zero, so the magnitude grows by one.
    std::uint64_t magnitude = 0;
    for (char ch : whole) {
        if (is_digit(ch)) {
            magnitude = magnitude * 10 + static_cast<std::uint64_t>(ch - '0');
        }
    }
    if (!fraction.empty() && fraction.front() >= '5') {
        ++magnitude;
    }
    // The unsigned negation gives the right bits for INT64_MIN too.
    return static_cast<std::int64_t>(negative ? 0 - magnitude : magnitude);
}
