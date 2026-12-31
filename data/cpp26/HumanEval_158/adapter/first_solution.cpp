#include <cstddef>
#include <set>
#include <string>
#include <vector>

static std::size_t count_unique(const std::string& word) {
    return std::set<char>(word.begin(), word.end()).size();
}

/// Returns the word with the maximum number of unique characters.
///
/// The vector `words` contains different words. If several words have the
/// maximum number of unique characters, returns the one that comes first in
/// lexicographical order.
///
/// Examples:
///   find_max({"name", "of", "string"}) == "string"
///   find_max({"name", "enam", "game"}) == "enam"
///   find_max({"aaaaaaa", "bb", "cc"}) == "aaaaaaa"
std::string find_max(const std::vector<std::string>& words) {
    const std::string* best = nullptr;
    std::size_t best_count = 0;
    for (const auto& word : words) {
        const std::size_t count = count_unique(word);
        if (best == nullptr || count > best_count ||
            (count == best_count && word < *best)) {
            best = &word;
            best_count = count;
        }
    }
    return best == nullptr ? std::string{} : *best;
}
