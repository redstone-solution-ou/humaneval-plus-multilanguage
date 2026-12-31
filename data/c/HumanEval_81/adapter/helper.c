static void test_print_strings(const char *const *items, size_t len)
{
    fprintf(stderr, "[");
    for (size_t i = 0; i < len; i++) {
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

static void test_check(int c, const double *grades, size_t grades_len,
                       const char *const *expected, size_t expected_len)
{
    size_t result_len = SIZE_MAX;
    const char **result = numerical_letter_grade(grades, grades_len, &result_len);

    if (result_len != expected_len || (result == NULL && expected_len > 0)) {
        if (result_len == SIZE_MAX) {
            fprintf(stderr, "case %d: got %s with *result_len not set, expected ",
                    c, result == NULL ? "NULL" : "an array");
        } else {
            fprintf(stderr, "case %d: got %s of length %zu, expected ",
                    c, result == NULL ? "NULL" : "an array", result_len);
        }
        test_print_strings(expected, expected_len);
        fprintf(stderr, " of length %zu\n", expected_len);
        exit(1);
    }

    for (size_t i = 0; i < expected_len; i++) {
        if (result[i] == NULL || strcmp(result[i], expected[i]) != 0) {
            fprintf(stderr, "case %d: got ", c);
            test_print_strings(result, result_len);
            fprintf(stderr, ", expected ");
            test_print_strings(expected, expected_len);
            fprintf(stderr, "\n");
            exit(1);
        }
    }
    free(result);
}
