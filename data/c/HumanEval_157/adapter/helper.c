static void test_check(int c, double side_a, double side_b, double side_c, bool expected)
{
    bool result = right_angle_triangle(side_a, side_b, side_c);
    if (result != expected) {
        fprintf(stderr,
                "case %d: right_angle_triangle(%.17g, %.17g, %.17g) returned %s, expected %s\n",
                c, side_a, side_b, side_c,
                result ? "true" : "false",
                expected ? "true" : "false");
        exit(1);
    }
}
