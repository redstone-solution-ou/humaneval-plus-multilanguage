#include <algorithm>
#include <cstdint>
#include <stdexcept>
#include <string>
#include <variant>

static std::string to_binary(std::int64_t value) {
    std::string digits;
    do {
        digits.push_back(static_cast<char>('0' + value % 2));
        value /= 2;
    } while (value > 0);
    std::reverse(digits.begin(), digits.end());
    return "0b" + digits;
}

/// Computes the average of the integers from n through m (including n and m),
/// rounds it to the nearest integer and converts that to binary.
///
/// An average that lies exactly halfway between two integers is rounded to the
/// even one (for example, 26.5 is rounded to 26, and 7.5 is rounded to 8).
///
/// @param n a positive integer, the start of the range
/// @param m a positive integer, the end of the range
/// @return the binary representation as a std::string with the prefix "0b" and
///         no leading zeros, or the std::int64_t value -1 if n is greater than m
///
/// Examples:
///   rounded_avg(1, 5)   => "0b11"
///   rounded_avg(7, 5)   => -1
///   rounded_avg(10, 20) => "0b1111"
///   rounded_avg(20, 33) => "0b11010"
std::variant<std::string, std::int64_t> rounded_avg(std::int64_t n, std::int64_t m) {
    if (n > m) {
        return std::int64_t{-1};
    }
    // The average of consecutive integers is the average of the two ends.
    const std::int64_t sum = n + m;
    std::int64_t average = sum / 2;
    if (sum % 2 != 0 && average % 2 != 0) {
        ++average;  // halfway: round to the even neighbour
    }
    return to_binary(average);
}
