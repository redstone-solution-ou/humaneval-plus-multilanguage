static void test_check(int c, const std::vector<double>& l, double t, bool expected) {
    const bool result = below_threshold(l, t);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << (result ? "true" : "false")
                  << ", expected " << (expected ? "true" : "false") << std::endl;
        std::exit(1);
    }
}
