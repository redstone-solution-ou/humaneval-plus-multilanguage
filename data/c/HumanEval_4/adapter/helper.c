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

static void test_check(int c, const double *numbers, size_t count, double expected)
{
    double result = mean_absolute_deviation(numbers, count);
    if (!test_close(result, expected)) {
        fprintf(stderr, "case %d: got %.17g, expected %.17g\n", c, result, expected);
        exit(1);
    }
}
