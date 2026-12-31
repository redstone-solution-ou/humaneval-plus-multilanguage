static bool test_close(double result, double expected)
{
    if (isnan(expected)) {
        return isnan(result);
    }
    if (isinf(expected) || isinf(result)) {
        return result == expected;
    }
    return fabs(result - expected) <= 1e-06 + 1e-7 * fabs(expected);
}

static void test_check(int c, double a, double h, double expected)
{
    double result = triangle_area(a, h);
    if (!test_close(result, expected)) {
        fprintf(stderr, "case %d: triangle_area(%.17g, %.17g) returned %.17g, expected %.17g\n",
                c, a, h, result, expected);
        exit(1);
    }
}
