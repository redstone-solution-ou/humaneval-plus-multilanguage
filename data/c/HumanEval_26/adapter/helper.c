static void test_print_array(const int64_t *items, size_t count)
{
    if (items == NULL && count > 0) {
        fprintf(stderr, "NULL (count %zu)", count);
        return;
    }
    fprintf(stderr, "{");
    for (size_t i = 0; i < count; i++) {
        fprintf(stderr, "%s%lld", i > 0 ? ", " : "", (long long)items[i]);
    }
    fprintf(stderr, "}");
}

static void test_check(int c, const int64_t *numbers, size_t count,
                       const int64_t *expected, size_t expected_count)
{
    size_t result_count = 0;
    int64_t *result = remove_duplicates(numbers, count, &result_count);

    bool ok = result_count == expected_count && (result != NULL || expected_count == 0);
    for (size_t i = 0; ok && i < expected_count; i++) {
        ok = result[i] == expected[i];
    }

    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        if (result_count > count) {
            fprintf(stderr, "an invalid result count %zu", result_count);
        } else {
            test_print_array(result, result_count);
        }
        fprintf(stderr, ", expected ");
        test_print_array(expected, expected_count);
        fprintf(stderr, "\n");
        exit(1);
    }
    free(result);
}
