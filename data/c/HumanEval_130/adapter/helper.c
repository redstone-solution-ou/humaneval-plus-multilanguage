static void test_print_doubles(const double *values, size_t len)
{
    if (values == NULL) {
        fprintf(stderr, "NULL (length %zu)", len);
        return;
    }
    fprintf(stderr, "{");
    for (size_t i = 0; i < len; i++) {
        fprintf(stderr, "%s%.17g", i > 0 ? ", " : "", values[i]);
    }
    fprintf(stderr, "}");
}

static bool test_close(double result, double expected)
{
    return fabs(result - expected) <= 1e-06 + 1e-7 * fabs(expected);
}

static void test_check(int c, int64_t n, const double *expected, size_t expected_len)
{
    size_t len = 0;
    double *result = tri(n, &len);
    bool ok = len == expected_len && (result != NULL || expected_len == 0);
    for (size_t i = 0; ok && i < expected_len; i++) {
        ok = test_close(result[i], expected[i]);
    }
    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        test_print_doubles(result, len);
        fprintf(stderr, ", expected ");
        test_print_doubles(expected, expected_len);
        fprintf(stderr, "\n");
        exit(1);
    }
    free(result);
}
