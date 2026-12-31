static bool test_close(double result, double expected)
{
    if (isnan(expected)) {
        return isnan(result);
    }
    if (result == expected) {
        return true;
    }
    if (!isfinite(result) || !isfinite(expected)) {
        return false;
    }
    return fabs(result - expected) <= 1e-06 + 1e-7 * fabs(expected);
}

static void test_check(int c, double side_a, double side_b, double side_c, double expected)
{
    double result = triangle_area(side_a, side_b, side_c);

    if (!test_close(result, expected)) {
        fprintf(stderr, "case %d: triangle_area(%.17g, %.17g, %.17g) returned %.17g, expected %.17g\n",
                c, side_a, side_b, side_c, result, expected);
        exit(1);
    }
}
