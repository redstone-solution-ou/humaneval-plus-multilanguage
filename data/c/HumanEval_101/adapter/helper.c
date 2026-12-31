static void test_print_words(const char *const *words, size_t n)
{
    fprintf(stderr, "[");
    for (size_t i = 0; words != NULL && i < n; i++) {
        fprintf(stderr, "%s\"%s\"", i > 0 ? ", " : "",
                words[i] != NULL ? words[i] : "(null)");
    }
    fprintf(stderr, "] (%zu words)", n);
}

static void test_check(int c, const char *s, const char *const *expected, size_t expected_count)
{
    size_t count = 0;
    char **result = words_string(s, &count);

    bool ok = count == expected_count && (count == 0 || result != NULL);
    for (size_t i = 0; ok && i < count; i++) {
        ok = result[i] != NULL && strcmp(result[i], expected[i]) == 0;
    }
    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        test_print_words((const char *const *)result, count);
        fprintf(stderr, ", expected ");
        test_print_words(expected, expected_count);
        fprintf(stderr, "\n");
        exit(1);
    }

    for (size_t i = 0; i < count; i++) {
        free(result[i]);
    }
    free(result);
}
