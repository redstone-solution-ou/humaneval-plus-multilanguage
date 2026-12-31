static void test_check(int c, const double *numbers, size_t count, double expected)
{
    double result = max_element(numbers, count);
    if (result == expected) {
        return;
    }
    if (!(fabs(result - expected) <= 1e-06 + 1e-7 * fabs(expected))) {
        fprintf(stderr, "case %d: got %.17g, expected %.17g\n", c, result, expected);
        exit(1);
    }
}
