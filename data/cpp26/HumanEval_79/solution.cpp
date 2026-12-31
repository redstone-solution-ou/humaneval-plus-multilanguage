#include <algorithm>
#include <stdexcept>
#include <string>

/// Converts a non-negative number, given in decimal form, to binary format.
///
/// Returns a string in which each character represents a binary digit, so each
/// of these characters is '0' or '1'. There is an extra couple of characters
/// "db" at the beginning and at the end of the string. The extra characters
/// are there to help with the format.
///
/// The number can be larger than 64 bits, so it is passed as an `__int128`.
///
/// Examples:
///   decimal_to_binary(15)   // returns "db1111db"
///   decimal_to_binary(32)   // returns "db100000db"
std::string decimal_to_binary(__int128 decimal) {
    std::string digits;
    do {
        digits.push_back(decimal % 2 == 0 ? '0' : '1');
        decimal /= 2;
    } while (decimal != 0);
    std::ranges::reverse(digits);
    return "db" + digits + "db";
}
