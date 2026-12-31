#include <algorithm>
#include <array>
#include <cstddef>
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
    static constexpr std::array<std::string_view, 10> words{
        "zero", "one", "two", "three", "four",
        "five", "six", "seven", "eight", "nine"};

    std::array<std::size_t, 10> counts{};
    std::size_t pos = 0;
    while (pos < numbers.size()) {
        const std::size_t end = std::min(numbers.find(' ', pos), numbers.size());
        const std::string_view word = numbers.substr(pos, end - pos);
        if (!word.empty()) {
            const auto it = std::ranges::find(words, word);
            if (it == words.end()) {
                throw std::invalid_argument("invalid number word");
            }
            ++counts[static_cast<std::size_t>(it - words.begin())];
        }
        pos = end + 1;
    }

    std::string result;
    for (std::size_t digit = 0; digit < words.size(); ++digit) {
        for (std::size_t i = 0; i < counts[digit]; ++i) {
            if (!result.empty()) {
                result += ' ';
            }
            result += words[digit];
        }
    }
    return result;
}
