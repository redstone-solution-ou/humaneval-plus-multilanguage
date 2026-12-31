#include <algorithm>
#include <stdexcept>
#include <string>

/// Converts a non-negative number in decimal form to binary format.
///
/// Returns a string in which each character represents a binary digit, '0' or
/// '1'. There is an extra couple of characters "db" at the beginning and at the
/// end of the string. The extra characters are there to help with the format.
///
/// The number can be larger than 2^64, so it is passed as a 128-bit integer.
///
/// Examples:
///   decimal_to_binary(15)   // returns "db1111db"
///   decimal_to_binary(32)   // returns "db100000db"
std::string decimal_to_binary(__int128 decimal) {
    std::string digits;
    do {
        digits.push_back((decimal & 1) != 0 ? '1' : '0');
        decimal >>= 1;
    } while (decimal > 0);
    std::reverse(digits.begin(), digits.end());
    return "db" + digits + "db";
}
