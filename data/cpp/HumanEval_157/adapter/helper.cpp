static void test_check(int c, double side_a, double side_b, double side_c, bool expected) {
    const bool result = right_angle_triangle(side_a, side_b, side_c);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << (result ? "true" : "false")
                  << ", expected " << (expected ? "true" : "false") << std::endl;
        std::exit(1);
    }
}
