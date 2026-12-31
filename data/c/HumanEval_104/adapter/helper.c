static void test_print_array(const int64_t *a, size_t n)
{
    fprintf(stderr, "[");
    for (size_t i = 0; i < n; i++) {
        fprintf(stderr, "%s%lld", i ? ", " : "", (long long)a[i]);
    }
    fprintf(stderr, "]");
}

static void test_check(int c, const int64_t *x, size_t n,
                       const int64_t *expected, size_t expected_len)
{
    size_t len = 0;
    int64_t *result = unique_digits(x, n, &len);

    if (result == NULL && len != 0) {
        fprintf(stderr, "case %d: got NULL with length %zu, expected ", c, len);
        test_print_array(expected, expected_len);
        fprintf(stderr, "\n");
        exit(1);
    }

    bool ok = len == expected_len;
    for (size_t i = 0; ok && i < len; i++) {
        ok = result[i] == expected[i];
    }
    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        if (len > n) {
            fprintf(stderr, "an array of invalid length %zu", len);
        } else {
            test_print_array(result, len);
        }
        fprintf(stderr, ", expected ");
        test_print_array(expected, expected_len);
        fprintf(stderr, "\n");
        exit(1);
    }
    free(result);
}
