static void test_print_strings(const char *const *items, size_t n)
{
    if (items == NULL && n > 0) {
        fprintf(stderr, "NULL (count %zu)", n);
        return;
    }
    fputc('{', stderr);
    for (size_t i = 0; i < n; i++) {
        if (i > 0) {
            fputs(", ", stderr);
        }
        if (items[i] == NULL) {
            fputs("NULL", stderr);
        } else {
            fprintf(stderr, "\"%s\"", items[i]);
        }
    }
    fputc('}', stderr);
}

static void test_check(int c, const char *const *strings, size_t count, const char *substring,
                       const char *const *expected, size_t expected_count)
{
    size_t got_count = 0;
    const char **got = filter_by_substring(strings, count, substring, &got_count);

    bool ok = got_count == expected_count && (got != NULL || expected_count == 0);
    for (size_t i = 0; ok && i < expected_count; i++) {
        ok = got[i] != NULL && strcmp(got[i], expected[i]) == 0;
    }
    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        if (got_count > count) {
            fprintf(stderr, "an array with invalid count %zu", got_count);
        } else {
            test_print_strings((const char *const *)got, got_count);
        }
        fputs(", expected ", stderr);
        test_print_strings(expected, expected_count);
        fputc('\n', stderr);
        exit(1);
    }
    free(got);
}
