#include <cctype>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <stdexcept>
#include <string>

/// Takes a string representing a number and returns the closest integer to it.
/// If the number is equidistant from two integers, rounds it away from zero.
///
/// The result fits in a 64-bit signed integer.
///
/// Examples:
///   closest_integer("10")    returns 10
///   closest_integer("15.3")  returns 15
///
/// Note:
/// Rounding away from zero means that if the given number is equidistant from
/// two integers, the one you should return is the one that is the farthest
/// from zero. For example, closest_integer("14.5") should return 15 and
/// closest_integer("-14.5") should return -15.
std::int64_t closest_integer(const std::string& value) {
    // Read the decimal text exactly: a double cannot hold every 64-bit integer.
    std::size_t i = 0;
    const std::size_t n = value.size();
    while (i < n && std::isspace(static_cast<unsigned char>(value[i]))) ++i;
    bool negative = false;
    if (i < n && (value[i] == '+' || value[i] == '-')) {
        negative = value[i] == '-';
        ++i;
    }
    std::string digits;
    while (i < n && std::isdigit(static_cast<unsigned char>(value[i]))) digits += value[i++];
    long long point = static_cast<long long>(digits.size());
    if (i < n && value[i] == '.') {
        ++i;
        while (i < n && std::isdigit(static_cast<unsigned char>(value[i]))) digits += value[i++];
    }
    bool exact = !digits.empty();
    if (exact && i < n && (value[i] == 'e' || value[i] == 'E')) {
        std::size_t j = i + 1;
        bool exp_negative = false;
        if (j < n && (value[j] == '+' || value[j] == '-')) {
            exp_negative = value[j] == '-';
            ++j;
        }
        if (j < n && std::isdigit(static_cast<unsigned char>(value[j]))) {
            long long exponent = 0;
            while (j < n && std::isdigit(static_cast<unsigned char>(value[j]))) {
                if (exponent < 100000) exponent = exponent * 10 + (value[j] - '0');
                ++j;
            }
            point += exp_negative ? -exponent : exponent;
            i = j;
        }
    }
    while (i < n && std::isspace(static_cast<unsigned char>(value[i]))) ++i;
    if (!exact || i != n) {
        // Not a plain decimal number: std::llround rounds halfway cases away from zero.
        return std::llround(std::strtod(value.c_str(), nullptr));
    }

    const long long size = static_cast<long long>(digits.size());
    std::uint64_t magnitude = 0;
    for (long long k = 0; k < point; ++k) {
        const int digit = k < size ? digits[static_cast<std::size_t>(k)] - '0' : 0;
        if (magnitude == 0 && digit == 0) continue;
        magnitude = magnitude * 10 + static_cast<std::uint64_t>(digit);
    }
    // The first digit of the fraction decides: a half or more rounds away from zero.
    if (point >= 0 && point < size && digits[static_cast<std::size_t>(point)] >= '5') ++magnitude;
    if (negative) return static_cast<std::int64_t>(~magnitude + 1);
    return static_cast<std::int64_t>(magnitude);
}
