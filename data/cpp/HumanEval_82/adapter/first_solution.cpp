#include <cstddef>
#include <stdexcept>
#include <string>

static std::size_t count_code_points(const std::string& text) {
    std::size_t count = 0;
    for (unsigned char byte : text) {
        // Continuation bytes of UTF-8 have the form 10xxxxxx.
        if ((byte & 0xC0) != 0x80) {
            ++count;
        }
    }
    return count;
}

/// Returns true if the length of `text` is a prime number, false otherwise.
///
/// `text` is valid UTF-8, and its length is the number of characters (Unicode
/// code points) in it. For ASCII text, this is the same as `text.size()`.
///
/// Examples:
///   prime_length("Hello") == true
///   prime_length("abcdcba") == true
///   prime_length("kittens") == true
///   prime_length("orange") == false
bool prime_length(const std::string& text) {
    const std::size_t length = count_code_points(text);
    if (length < 2) {
        return false;
    }
    for (std::size_t divisor = 2; divisor * divisor <= length; ++divisor) {
        if (length % divisor == 0) {
            return false;
        }
    }
    return true;
}
