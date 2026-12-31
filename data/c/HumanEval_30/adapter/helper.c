static void test_print_array(const double *a, size_t n)
{
    if (a == NULL && n > 0) {
        fprintf(stderr, "NULL (length %zu)", n);
        return;
    }
    fprintf(stderr, "[");
    for (size_t i = 0; i < n; i++) {
        fprintf(stderr, "%s%.17g", i ? ", " : "", a[i]);
    }
    fprintf(stderr, "]");
}

static bool test_close(double got, double expected)
{
    return fabs(got - expected) <= 1e-06 + 1e-7 * fabs(expected);
}

static void test_check(int c, const double *numbers, size_t size,
                       const double *expected, size_t expected_size)
{
    size_t got_size = 0;
    double *got = get_positive(numbers, size, &got_size);

    bool ok = got_size == expected_size && (got != NULL || got_size == 0);
    for (size_t i = 0; ok && i < expected_size; i++) {
        ok = test_close(got[i], expected[i]);
    }
    if (!ok) {
        fprintf(stderr, "case %d: expected ", c);
        test_print_array(expected, expected_size);
        fprintf(stderr, ", got length %zu: ", got_size);
        test_print_array(got, got_size);
        fprintf(stderr, "\n");
        exit(1);
    }
    free(got);
}
