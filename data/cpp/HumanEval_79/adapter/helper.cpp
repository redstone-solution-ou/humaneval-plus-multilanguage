// Reads a 128-bit integer from its decimal digits (C++ has no 128-bit literals).
static __int128 test_int128(const char* text) {
    const bool negative = *text == '-';
    if (negative) {
        ++text;
    }
    __int128 value = 0;
    for (; *text != '\0'; ++text) {
        const int digit = *text - '0';
        value = value * 10 + (negative ? -digit : digit);
    }
    return value;
}

static void test_check(int c, __int128 decimal, const std::string& expected) {
    const std::string result = decimal_to_binary(decimal);
    if (result != expected) {
        std::cerr << "case " << c << ": got \"" << result << "\", expected \"" << expected << "\"" << std::endl;
        std::exit(1);
    }
}
