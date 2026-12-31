static void test_check(int c, const std::string& date, bool expected) {
    const bool result = valid_date(date);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << (result ? "true" : "false")
                  << ", expected " << (expected ? "true" : "false") << '\n';
        std::exit(1);
    }
}
