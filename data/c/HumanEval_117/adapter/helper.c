static void test_print_words(const char *const *words, size_t len)
{
    fprintf(stderr, "[");
    for (size_t i = 0; i < len; i++) {
        if (i > 0) {
            fprintf(stderr, ", ");
        }
        if (words[i] == NULL) {
            fprintf(stderr, "NULL");
        } else {
            fprintf(stderr, "\"%s\"", words[i]);
        }
    }
    fprintf(stderr, "]");
}

static void test_check(int c, const char *s, int64_t n, const char **expected, size_t expected_len)
{
    size_t len = 0;
    char **result = select_words(s, n, &len);

    if (result == NULL && len > 0) {
        fprintf(stderr, "case %d: got NULL with length %zu, expected ", c, len);
        test_print_words((const char *const *)expected, expected_len);
        fprintf(stderr, "\n");
        exit(1);
    }

    bool ok = len == expected_len;
    for (size_t i = 0; ok && i < len; i++) {
        ok = result[i] != NULL && strcmp(result[i], expected[i]) == 0;
    }

    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        test_print_words((const char *const *)result, len);
        fprintf(stderr, ", expected ");
        test_print_words((const char *const *)expected, expected_len);
        fprintf(stderr, "\n");
        exit(1);
    }

    for (size_t i = 0; i < len; i++) {
        free(result[i]);
    }
    free(result);
}
