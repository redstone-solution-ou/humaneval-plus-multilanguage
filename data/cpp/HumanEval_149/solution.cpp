#include <algorithm>
#include <stdexcept>
#include <string>
#include <vector>

/// Removes the strings that have an odd length from a list of strings, and
/// returns the remaining strings in sorted order.
///
/// The result is sorted by ascending length. Strings of the same length are
/// sorted alphabetically (by the order of `std::string::operator<`).
/// The list may contain duplicates, and the result keeps them.
///
/// @param lst The list of strings. It may be empty.
/// @return The strings of even length, sorted by length, then alphabetically.
///
/// Examples:
///   sorted_list_sum({"aa", "a", "aaa"}) returns {"aa"}
///   sorted_list_sum({"ab", "a", "aaa", "cd"}) returns {"ab", "cd"}
std::vector<std::string> sorted_list_sum(const std::vector<std::string>& lst) {
    std::vector<std::string> result;
    for (const std::string& word : lst) {
        if (word.size() % 2 == 0) {
            result.push_back(word);
        }
    }
    std::sort(result.begin(), result.end(),
              [](const std::string& a, const std::string& b) {
                  if (a.size() != b.size()) {
                      return a.size() < b.size();
                  }
                  return a < b;
              });
    return result;
}
