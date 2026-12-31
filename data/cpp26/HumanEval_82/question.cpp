#include <stdexcept>
#include <string>
#include <string_view>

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
    throw std::logic_error("not implemented");
}
