static void test_print_array(const double *a, size_t n)
{
    fprintf(stderr, "[");
    if (a == NULL && n > 0) {
        fprintf(stderr, "NULL");
    } else {
        for (size_t i = 0; i < n; i++) {
            fprintf(stderr, "%s%.17g", i > 0 ? ", " : "", a[i]);
        }
    }
    fprintf(stderr, "] (length %zu)", n);
}

static bool test_close(double result, double expected)
{
    return fabs(result - expected) <= 1e-06 + 1e-7 * fabs(expected);
}

static void test_check(int c, const double *xs, size_t n,
                       const double *expected, size_t expected_len)
{
    size_t len = 0;
    double *result = derivative(xs, n, &len);

    bool ok = len == expected_len && (result != NULL || expected_len == 0);
    for (size_t i = 0; ok && i < expected_len; i++) {
        ok = test_close(result[i], expected[i]);
    }

    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        if (len == expected_len) {
            test_print_array(result, len);
        } else {
            /* The length is wrong: print only the items that can be compared. */
            test_print_array(result, len < expected_len ? len : expected_len);
            fprintf(stderr, " with reported length %zu", len);
        }
        fprintf(stderr, ", expected ");
        test_print_array(expected, expected_len);
        fprintf(stderr, "\n");
        exit(1);
    }
    free(result);
}
