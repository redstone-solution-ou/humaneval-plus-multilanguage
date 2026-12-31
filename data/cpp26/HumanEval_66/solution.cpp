#include <algorithm>
#include <cstdint>
#include <stdexcept>
#include <string_view>

/// Returns the sum of the ASCII codes of the uppercase letters ('A' to 'Z')
/// in `s`. All other characters are ignored.
///
/// Examples:
///     digit_sum("") == 0
///     digit_sum("abAB") == 131
///     digit_sum("abcCd") == 67
///     digit_sum("helloE") == 69
///     digit_sum("woArBld") == 131
///     digit_sum("aAaaaXa") == 153
std::int64_t digit_sum(std::string_view s) {
    return std::ranges::fold_left(s, std::int64_t{0}, [](std::int64_t sum, char ch) {
        return (ch >= 'A' && ch <= 'Z') ? sum + static_cast<std::int64_t>(ch) : sum;
    });
}
