// Decimal text of a 128-bit integer.
static std::string test_to_string(__int128 value) {
    const bool negative = value < 0;
    unsigned __int128 rest = static_cast<unsigned __int128>(value);
    if (negative) {
        rest = 0 - rest;
    }
    std::string digits;
    do {
        digits.push_back(static_cast<char>('0' + static_cast<int>(rest % 10)));
        rest /= 10;
    } while (rest != 0);
    if (negative) {
        digits.push_back('-');
    }
    std::reverse(digits.begin(), digits.end());
    return digits;
}

// The expected value is given as decimal text, because C++ has no 128-bit literals.
static void test_check(int c, const std::vector<std::int64_t>& lst, const std::string& expected) {
    const __int128 result = sum_squares(lst);
    const std::string actual = test_to_string(result);
    if (actual != expected) {
        std::cerr << "case " << c << ": got " << actual << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
