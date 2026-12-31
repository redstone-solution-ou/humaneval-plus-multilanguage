static std::string test_to_string(__int128 value) {
    if (value == 0) {
        return "0";
    }
    const bool negative = value < 0;
    std::string digits;
    while (value != 0) {
        const int digit = static_cast<int>(value % 10);
        digits.push_back(static_cast<char>('0' + (digit < 0 ? -digit : digit)));
        value /= 10;
    }
    if (negative) {
        digits.push_back('-');
    }
    std::ranges::reverse(digits);
    return digits;
}

// The expected value is written in decimal, because C++ has no 128-bit literals.
static void test_check(int c, std::int64_t n, const std::string& expected) {
    const std::string result = test_to_string(fibfib(n));
    if (result != expected) {
        std::cerr << "case " << c << ": fibfib(" << n << ") returned " << result
                  << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
