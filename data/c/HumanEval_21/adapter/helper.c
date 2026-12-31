static void test_print_doubles(const double *values, size_t count)
{
    if (values == NULL) {
        fprintf(stderr, "NULL");
        return;
    }
    fprintf(stderr, "{");
    for (size_t i = 0; i < count; i++) {
        fprintf(stderr, "%s%.17g", i > 0 ? ", " : "", values[i]);
    }
    fprintf(stderr, "}");
}

static bool test_close(double result, double expected)
{
    return result == expected
        || fabs(result - expected) <= 1e-06 + 1e-7 * fabs(expected);
}

static void test_check(int c, const double *numbers, size_t count,
                       const double *expected, size_t expected_count)
{
    size_t result_count = 0;
    double *result = rescale_to_unit(numbers, count, &result_count);

    bool ok = result_count == expected_count
        && (result != NULL || expected_count == 0);
    for (size_t i = 0; ok && i < expected_count; i++) {
        ok = test_close(result[i], expected[i]);
    }

    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        test_print_doubles(result, result_count);
        fprintf(stderr, " (length %zu), expected ", result_count);
        test_print_doubles(expected, expected_count);
        fprintf(stderr, " (length %zu)\n", expected_count);
        exit(1);
    }
    free(result);
}
