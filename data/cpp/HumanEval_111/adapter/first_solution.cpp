#include <algorithm>
#include <cstddef>
#include <cstdint>
#include <map>
#include <stdexcept>
#include <string>

/// Given a string of space-separated lowercase letters, returns a map from each
/// letter with the most repetitions to its count.
/// If several letters have the same highest count, returns all of them.
///
/// The string is UTF-8 text and can hold non-ASCII letters. A letter is one
/// Unicode code point, not one byte; each key of the result is the UTF-8
/// encoding of one letter. Only the space character ' ' (U+0020) is a
/// separator, and extra spaces are ignored.
///
/// Examples:
///   histogram("a b c")     returns {{"a", 1}, {"b", 1}, {"c", 1}}
///   histogram("a b b a")   returns {{"a", 2}, {"b", 2}}
///   histogram("a b c a b") returns {{"a", 2}, {"b", 2}}
///   histogram("b b b b a") returns {{"b", 4}}
///   histogram("")          returns {}
std::map<std::string, std::int64_t> histogram(const std::string& test) {
    // The space byte never occurs inside a multi-byte UTF-8 sequence, so
    // splitting on it keeps every letter whole.
    std::map<std::string, std::int64_t> counts;
    std::int64_t best = 0;
    std::size_t start = 0;
    while (start < test.size()) {
        std::size_t end = test.find(' ', start);
        if (end == std::string::npos) {
            end = test.size();
        }
        if (end > start) {
            best = std::max(best, ++counts[test.substr(start, end - start)]);
        }
        start = end + 1;
    }
    std::erase_if(counts, [best](const auto& entry) { return entry.second != best; });
    return counts;
}
