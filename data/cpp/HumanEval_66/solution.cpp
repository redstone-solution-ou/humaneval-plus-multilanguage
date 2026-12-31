#include <cstdint>
#include <stdexcept>
#include <string>

/// Returns the sum of the ASCII codes of the uppercase characters
/// ('A' to 'Z') in `s`. All other characters are ignored.
///
/// Examples:
///     digit_sum("") => 0
///     digit_sum("abAB") => 131
///     digit_sum("abcCd") => 67
///     digit_sum("helloE") => 69
///     digit_sum("woArBld") => 131
///     digit_sum("aAaaaXa") => 153
std::int64_t digit_sum(const std::string& s) {
    std::int64_t sum = 0;
    for (char ch : s) {
        if (ch >= 'A' && ch <= 'Z') {
            sum += ch;
        }
    }
    return sum;
}
