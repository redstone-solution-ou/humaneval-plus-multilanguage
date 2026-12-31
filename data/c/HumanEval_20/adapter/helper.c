static bool test_close(double result, double expected)
{
    return fabs(result - expected) <= 1e-06 + 1e-7 * fabs(expected);
}

static void test_check(int c, const double *numbers, size_t count,
                       double expected_smaller, double expected_larger)
{
    ClosestPair result = find_closest_elements(numbers, count);
    if (!test_close(result.smaller, expected_smaller) ||
        !test_close(result.larger, expected_larger)) {
        fprintf(stderr, "case %d: got (%.17g, %.17g), expected (%.17g, %.17g)\n",
                c, result.smaller, result.larger,
                expected_smaller, expected_larger);
        exit(1);
    }
}
