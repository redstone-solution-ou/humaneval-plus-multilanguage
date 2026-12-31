#include <stdexcept>
#include <string>
#include <string_view>

/// You are given a word. Your task is to find the closest vowel that stands
/// between two consonants from the right side of the word (case sensitive).
///
/// Vowels at the beginning and at the end of the word don't count. Return an
/// empty string if there is no vowel that meets the above condition.
///
/// You may assume that the given string contains English letters only.
///
/// Examples:
///   get_closest_vowel("yogurt") == "u"
///   get_closest_vowel("FULL") == "U"
///   get_closest_vowel("quick") == ""
///   get_closest_vowel("ab") == ""
std::string get_closest_vowel(std::string_view word)
{
    throw std::logic_error("not implemented");
}
