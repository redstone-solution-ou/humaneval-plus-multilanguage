static void test_print_list(const char *const *items, size_t count)
{
    fprintf(stderr, "[");
    for (size_t i = 0; i < count; i++) {
        if (i > 0) {
            fprintf(stderr, ", ");
        }
        if (items[i] == NULL) {
            fprintf(stderr, "NULL");
        } else {
            fprintf(stderr, "\"%s\"", items[i]);
        }
    }
    fprintf(stderr, "]");
}

static void test_check(int c, const char *const *strings, size_t count,
                       const char *prefix, const char *const *expected,
                       size_t expected_count)
{
    size_t result_count = SIZE_MAX;
    const char **result = filter_by_prefix(strings, count, prefix, &result_count);

    bool ok = result_count == expected_count
              && (result != NULL || expected_count == 0);
    for (size_t i = 0; ok && i < expected_count; i++) {
        ok = result[i] != NULL && strcmp(result[i], expected[i]) == 0;
    }

    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        if (result_count > count) {
            fprintf(stderr, "an invalid result_count of %zu", result_count);
        } else if (result == NULL && result_count > 0) {
            fprintf(stderr, "NULL with a result_count of %zu", result_count);
        } else {
            test_print_list((const char *const *)result, result_count);
        }
        fprintf(stderr, ", expected ");
        test_print_list(expected, expected_count);
        fprintf(stderr, "\n");
        exit(1);
    }
    free(result);
}
