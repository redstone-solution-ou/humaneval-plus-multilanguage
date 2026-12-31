static void test_check(int c, const double *l, size_t n, double expected)
{
    double result = median(l, n);
    double diff = result > expected ? result - expected : expected - result;
    double magnitude = expected < 0 ? -expected : expected;
    if (!(diff <= 1e-06 + 1e-7 * magnitude)) {
        fprintf(stderr, "case %d: got %.17g, expected %.17g\n", c, result, expected);
        exit(1);
    }
}
