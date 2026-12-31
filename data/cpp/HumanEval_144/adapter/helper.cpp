static void test_check(int c, const std::string& x, const std::string& n, bool expected) {
    const bool result = simplify(x, n);
    if (result != expected) {
        std::cerr << "case " << c << ": simplify(\"" << x << "\", \"" << n << "\") returned "
                  << std::boolalpha << result << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
