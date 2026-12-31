static void test_check(int c, std::int64_t n, std::int64_t expected) {
    const std::int64_t result = car_race_collision(n);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << result
                  << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
