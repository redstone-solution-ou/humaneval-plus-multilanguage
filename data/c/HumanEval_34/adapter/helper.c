static void test_print_array(const int64_t *a, size_t len)
{
    if (a == NULL && len > 0) {
        fprintf(stderr, "NULL (length %zu)", len);
        return;
    }
    fprintf(stderr, "{");
    for (size_t i = 0; i < len; i++) {
        fprintf(stderr, "%s%lld", i > 0 ? ", " : "", (long long)a[i]);
    }
    fprintf(stderr, "}");
}

static void test_check(int c, const int64_t *l, size_t l_len,
                       const int64_t *expected, size_t expected_len)
{
    size_t result_len = 0;
    int64_t *result = unique(l, l_len, &result_len);

    bool ok = result_len == expected_len && (result != NULL || result_len == 0);
    for (size_t i = 0; ok && i < expected_len; i++) {
        ok = result[i] == expected[i];
    }

    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        if (result_len > l_len) {
            /* The length is not valid, so the elements are not safe to read. */
            fprintf(stderr, "an array of length %zu", result_len);
        } else {
            test_print_array(result, result_len);
        }
        fprintf(stderr, ", expected ");
        test_print_array(expected, expected_len);
        fprintf(stderr, "\n");
        exit(1);
    }
    free(result);
}
