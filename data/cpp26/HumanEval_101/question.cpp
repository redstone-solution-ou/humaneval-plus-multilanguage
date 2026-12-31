#include <stdexcept>
#include <string>
#include <vector>

/// Splits a string of words separated by commas or spaces into its words.
///
/// Returns the words in the order in which they appear in `s`. A run of
/// several separators counts as one, so the result never contains an empty
/// word; it is empty if `s` has no words. Every whitespace character (tabs,
/// newlines and Unicode whitespace included) counts as a space. `s` is UTF-8.
///
/// Examples:
///   words_string("Hi, my name is John")
///     // returns {"Hi", "my", "name", "is", "John"}
///   words_string("One, two, three, four, five, six")
///     // returns {"One", "two", "three", "four", "five", "six"}
std::vector<std::string> words_string(const std::string& s) {
    throw std::logic_error("not implemented");
}
