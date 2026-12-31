#include <stdexcept>
#include <string>

/// Returns a copy of `text` with all the vowels removed.
///
/// The vowels are the ASCII letters a, e, i, o and u, in lower case and in
/// upper case. All other characters are kept, in their original order.
///
/// Examples:
///   remove_vowels("") == ""
///   remove_vowels("abcdef\nghijklm") == "bcdf\nghjklm"
///   remove_vowels("abcdef") == "bcdf"
///   remove_vowels("aaaaa") == ""
///   remove_vowels("aaBAA") == "B"
///   remove_vowels("zbcd") == "zbcd"
std::string remove_vowels(const std::string& text) {
    throw std::logic_error("not implemented");
}
