static void test_check(int c, std::int64_t a, bool expected) {
    const bool result = is_cube(a);
    if (result != expected) {
        std::cerr << "case " << c << ": is_cube(" << a << ") returned "
                  << std::boolalpha << result << ", expected " << expected
                  << std::endl;
        std::exit(1);
    }
}
