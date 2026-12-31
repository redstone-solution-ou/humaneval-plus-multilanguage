static std::string test_to_string(__int128 value) {
    if (value == 0) {
        return "0";
    }
    const bool negative = value < 0;
    unsigned __int128 rest = static_cast<unsigned __int128>(value);
    if (negative) {
        rest = -rest;
    }
    std::string digits;
    while (rest > 0) {
        digits.push_back(static_cast<char>('0' + static_cast<int>(rest % 10)));
        rest /= 10;
    }
    if (negative) {
        digits.push_back('-');
    }
    std::reverse(digits.begin(), digits.end());
    return digits;
}

// The expected value is given in decimal, because C++ has no 128-bit literals.
static void test_check(int c, std::int64_t n, const std::string& expected) {
    const std::string result = test_to_string(fibfib(n));
    if (result != expected) {
        std::cerr << "case " << c << ": fibfib(" << n << ") returned " << result
                  << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
