#include <stdexcept>
#include <string>
#include <string_view>

/// Sorts a space-delimited string of number words from "zero" to "nine".
///
/// Valid words are "zero", "one", "two", "three", "four", "five", "six",
/// "seven", "eight" and "nine".
/// Returns the string with the numbers sorted from smallest to largest,
/// separated by single spaces.
///
/// Example:
///   sort_numbers("three one five") == "one three five"
std::string sort_numbers(std::string_view numbers) {
    throw std::logic_error("not implemented");
}
