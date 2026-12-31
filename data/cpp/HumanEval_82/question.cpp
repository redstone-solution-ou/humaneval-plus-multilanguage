#include <stdexcept>
#include <string>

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
    throw std::logic_error("not implemented");
}
