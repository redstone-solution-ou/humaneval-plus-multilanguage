#include <cstddef>
#include <set>
#include <stdexcept>
#include <string>
#include <vector>

static std::size_t count_unique_chars(const std::string& word) {
    return std::set<char>(word.begin(), word.end()).size();
}

/// Returns the word with the maximum number of unique characters.
///
/// The vector `words` contains different words. If multiple words have the
/// maximum number of unique characters, returns the one which comes first in
/// lexicographical order.
///
/// Examples:
///   find_max({"name", "of", "string"}) == "string"
///   find_max({"name", "enam", "game"}) == "enam"
///   find_max({"aaaaaaa", "bb", "cc"}) == "aaaaaaa"
std::string find_max(const std::vector<std::string>& words) {
    if (words.empty()) {
        return "";
    }
    const std::string* best = &words.front();
    std::size_t best_count = count_unique_chars(*best);
    for (const std::string& word : words) {
        const std::size_t count = count_unique_chars(word);
        if (count > best_count || (count == best_count && word < *best)) {
            best = &word;
            best_count = count;
        }
    }
    return *best;
}
