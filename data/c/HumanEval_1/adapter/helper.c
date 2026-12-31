static void test_print_strings(const char *const *items, size_t count)
{
    fputc('[', stderr);
    for (size_t i = 0; i < count; i++) {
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

static void test_check(int c, const char *paren_string, const char *const *expected, size_t expected_count)
{
    size_t count = 0;
    char **result = separate_paren_groups(paren_string, &count);

    if (result == NULL && count > 0) {
        fprintf(stderr, "case %d: got NULL with count %zu, expected ", c, count);
        test_print_strings(expected, expected_count);
        fputc('\n', stderr);
        exit(1);
    }

    bool ok = count == expected_count;
    for (size_t i = 0; ok && i < count; i++) {
        ok = result[i] != NULL && strcmp(result[i], expected[i]) == 0;
    }
    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        test_print_strings((const char *const *)result, count);
        fputs(", expected ", stderr);
        test_print_strings(expected, expected_count);
        fputc('\n', stderr);
        exit(1);
    }

    for (size_t i = 0; i < count; i++) {
        free(result[i]);
    }
    free(result);
}
