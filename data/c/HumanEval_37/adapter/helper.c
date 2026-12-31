static void test_print_array(const double *a, size_t n)
{
    if (a == NULL && n > 0) {
        fprintf(stderr, "NULL");
        return;
    }
    fprintf(stderr, "{");
    for (size_t i = 0; i < n; i++) {
        fprintf(stderr, "%s%.17g", i ? ", " : "", a[i]);
    }
    fprintf(stderr, "}");
}

static void test_check(int c, const double *l, size_t n, const double *expected, size_t expected_n)
{
    double *result = sort_even(l, n);
    bool ok = n == expected_n && (result != NULL || expected_n == 0);
    for (size_t i = 0; ok && i < expected_n; i++) {
        ok = fabs(result[i] - expected[i]) <= 1e-06 + 1e-7 * fabs(expected[i]);
    }
    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        test_print_array(result, n);
        fprintf(stderr, ", expected ");
        test_print_array(expected, expected_n);
        fprintf(stderr, "\n");
        exit(1);
    }
    free(result);
}
