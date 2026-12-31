#include <algorithm>
#include <cstdint>
#include <stdexcept>
#include <string>
#include <string_view>

static bool is_prime(std::int64_t n) {
    if (n < 2) {
        return false;
    }
    for (std::int64_t d = 2; d * d <= n; ++d) {
        if (n % d == 0) {
            return false;
        }
    }
    return true;
}

/// Returns true if the length of `text` is a prime number, and false otherwise.
///
/// `text` is valid UTF-8, and its length is the number of Unicode code points
/// (for ASCII text, this is the number of bytes).
///
/// Examples:
///   prime_length("Hello") == true
///   prime_length("abcdcba") == true
///   prime_length("kittens") == true
///   prime_length("orange") == false
bool prime_length(std::string_view text) {
    // Every byte that is not a UTF-8 continuation byte starts a code point.
    const auto length = std::ranges::count_if(text, [](char c) {
        return (static_cast<unsigned char>(c) & 0xC0) != 0x80;
    });
    return is_prime(length);
}
