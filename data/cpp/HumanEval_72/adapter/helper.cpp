static void test_check(int c, const std::vector<std::int64_t>& q, std::int64_t w, bool expected) {
    const bool result = will_it_fly(q, w);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << (result ? "true" : "false")
                  << ", expected " << (expected ? "true" : "false") << std::endl;
        std::exit(1);
    }
}
