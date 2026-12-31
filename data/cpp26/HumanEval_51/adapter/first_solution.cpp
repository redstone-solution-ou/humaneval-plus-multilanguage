#include <stdexcept>
#include <string>
#include <string_view>

/// Returns a copy of `text` without its vowels.
///
/// The vowels are the ASCII letters a, e, i, o and u, in lowercase and in
/// uppercase. All the other characters are kept, in their original order.
///
/// Examples:
///   remove_vowels("") == ""
///   remove_vowels("abcdef\nghijklm") == "bcdf\nghjklm"
///   remove_vowels("abcdef") == "bcdf"
///   remove_vowels("aaaaa") == ""
///   remove_vowels("aaBAA") == "B"
///   remove_vowels("zbcd") == "zbcd"
std::string remove_vowels(std::string_view text) {
    constexpr std::string_view vowels = "aeiouAEIOU";
    std::string result(text);
    std::erase_if(result, [vowels](char c) { return vowels.contains(c); });
    return result;
}
