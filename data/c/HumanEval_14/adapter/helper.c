static void test_print_list(const char *const *items, size_t count)
{
    fputc('[', stderr);
    for (size_t i = 0; items != NULL && i < count; i++) {
        if (i > 0) {
            fputs(", ", stderr);
        }
        if (items[i] == NULL) {
            fputs("NULL", stderr);
        } else {
            fprintf(stderr, "\"%s\"", items[i]);
        }
    }
    fputc(']', stderr);
}

static void test_check(int c, const char *string, const char *const *expected, size_t expected_count)
{
    size_t count = SIZE_MAX;
    char **result = all_prefixes(string, &count);

    if (count == SIZE_MAX) {
        fprintf(stderr, "case %d: the result has no count (*count is not set), expected ", c);
        test_print_list(expected, expected_count);
        fprintf(stderr, " (count %zu)\n", expected_count);
        exit(1);
    }

    bool ok = count == expected_count && (result != NULL || count == 0);
    for (size_t i = 0; ok && i < count; i++) {
        ok = result[i] != NULL && strcmp(result[i], expected[i]) == 0;
    }

    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        if (result == NULL) {
            fputs("NULL", stderr);
        } else {
            test_print_list((const char *const *)result, count);
        }
        fprintf(stderr, " (count %zu), expected ", count);
        test_print_list(expected, expected_count);
        fprintf(stderr, " (count %zu)\n", expected_count);
        exit(1);
    }

    for (size_t i = 0; i < count; i++) {
        free(result[i]);
    }
    free(result);
}
