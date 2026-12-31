// Reads a decimal integer, because C++ has no literals wider than 64 bits.
static __int128 test_parse_int128(std::string_view text) {
    const bool negative = text.starts_with('-');
    if (negative) {
        text.remove_prefix(1);
    }
    __int128 value = 0;
    for (const char ch : text) {
        const int digit = ch - '0';
        value = value * 10 + (negative ? -digit : digit);
    }
    return value;
}

static void test_check(int c, std::string_view decimal, const std::string& expected) {
    const std::string result = decimal_to_binary(test_parse_int128(decimal));
    if (result != expected) {
        std::cerr << "case " << c << ": decimal_to_binary(" << decimal << ") returned \""
                  << result << "\", expected \"" << expected << "\"" << std::endl;
        std::exit(1);
    }
}
