#include <cstdio>

static void test_check(int c, const std::string& message, const std::string& expected) {
    const std::string result = encode(message);
    if (result != expected) {
        std::println(stderr, "case {}: encode({:?}) returned {:?}, expected {:?}",
                     c, message, result, expected);
        std::exit(1);
    }
}
