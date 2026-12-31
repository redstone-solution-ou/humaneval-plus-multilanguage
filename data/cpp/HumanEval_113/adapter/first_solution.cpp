#include <algorithm>
#include <stdexcept>
#include <string>
#include <vector>

/// Given a list of strings, where each string consists of only digits, return
/// a list. Each element i of the output should be "the number of odd elements
/// in the string i of the input." where all the i's should be replaced by the
/// number of odd digits in the i'th string of the input.
///
/// Examples:
///   odd_count({"1234567"})
///     // returns {"the number of odd elements 4n the str4ng 4 of the 4nput."}
///   odd_count({"3", "11111111"})
///     // returns {"the number of odd elements 1n the str1ng 1 of the 1nput.",
///     //          "the number of odd elements 8n the str8ng 8 of the 8nput."}
std::vector<std::string> odd_count(const std::vector<std::string>& lst) {
    std::vector<std::string> result;
    result.reserve(lst.size());
    for (const std::string& s : lst) {
        const auto count = std::count_if(s.begin(), s.end(), [](char ch) {
            return ch >= '0' && ch <= '9' && (ch - '0') % 2 == 1;
        });
        const std::string n = std::to_string(count);
        result.push_back("the number of odd elements " + n + "n the str" + n +
                         "ng " + n + " of the " + n + "nput.");
    }
    return result;
}
