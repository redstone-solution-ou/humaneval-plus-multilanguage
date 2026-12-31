#include <cstdint>
#include <stdexcept>
#include <string>

/// Counts the hexadecimal digits of `num` that are primes.
///
/// `num` is a hexadecimal number given as a string. A prime number (or a
/// prime) is a natural number greater than 1 that is not a product of two
/// smaller natural numbers.
/// Hexadecimal digits are 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F.
/// Prime numbers are 2, 3, 5, 7, 11, 13, 17, ...
/// So the digits to count are: 2, 3, 5, 7, B (= decimal 11), D (= decimal 13).
///
/// Note: you may assume that the input is always correct or an empty string,
/// and that the symbols A, B, C, D, E, F are always uppercase.
///
/// Examples:
///   hex_key("AB") returns 1
///   hex_key("1077E") returns 2
///   hex_key("ABED1A33") returns 4
///   hex_key("123456789ABCDEF0") returns 6
///   hex_key("2020") returns 2
std::int64_t hex_key(const std::string& num) {
    const std::string primes = "2357BD";
    std::int64_t count = 0;
    for (char digit : num) {
        if (primes.find(digit) != std::string::npos) {
            ++count;
        }
    }
    return count;
}
