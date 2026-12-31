#include <cstdlib>
#include <iostream>
#include <string>

static void test_check(int c, const std::string& word, const std::string& expected)
{
    const std::string result = get_closest_vowel(word);
    if (result != expected) {
        std::cerr << "case " << c << ": got \"" << result << "\", expected \"" << expected << "\"" << std::endl;
        std::exit(1);
    }
}
