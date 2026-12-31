#include <algorithm>
#include <array>
#include <cstddef>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>

namespace {

const std::array<std::string, 10> kDigitWords = {
    "zero", "one", "two", "three", "four",
    "five", "six", "seven", "eight", "nine"};

std::size_t digit_value(const std::string& word) {
    const auto it = std::find(kDigitWords.begin(), kDigitWords.end(), word);
    if (it == kDigitWords.end()) {
        throw std::invalid_argument("invalid number word: " + word);
    }
    return static_cast<std::size_t>(it - kDigitWords.begin());
}

}  // namespace

/// Sorts a space-delimited string of number words from "zero" to "nine".
///
/// Valid words are "zero", "one", "two", "three", "four", "five", "six",
/// "seven", "eight" and "nine".
///
/// Returns the string with the numbers sorted from smallest to largest,
/// separated by single spaces.
///
/// Example:
///   sort_numbers("three one five")  // returns "one three five"
std::string sort_numbers(const std::string& numbers) {
    std::istringstream input(numbers);
    std::vector<std::size_t> values;
    std::string word;
    while (input >> word) {
        values.push_back(digit_value(word));
    }
    std::sort(values.begin(), values.end());

    std::string result;
    for (const std::size_t value : values) {
        if (!result.empty()) {
            result += ' ';
        }
        result += kDigitWords[value];
    }
    return result;
}
