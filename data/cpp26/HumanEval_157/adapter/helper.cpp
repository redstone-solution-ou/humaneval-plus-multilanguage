static void test_check(int c, double side_a, double side_b, double side_c, bool expected) {
    const bool result = right_angle_triangle(side_a, side_b, side_c);
    if (result != expected) {
        std::cerr << "case " << c << ": right_angle_triangle returned "
                  << std::boolalpha << result << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
