static void test_print_strings(const char *const *items, size_t len)
{
    if (items == NULL) {
        fprintf(stderr, "NULL (length %zu)", len);
        return;
    }
    fprintf(stderr, "{");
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
    fprintf(stderr, "}");
}

static bool test_equal_strings(const char *const *a, size_t a_len,
                               const char *const *b, size_t b_len)
{
    if (a_len != b_len) {
        return false;
    }
    if (a_len == 0) {
        return true;
    }
    if (a == NULL || b == NULL) {
        return false;
    }
    for (size_t i = 0; i < a_len; i++) {
        if (a[i] == NULL || b[i] == NULL || strcmp(a[i], b[i]) != 0) {
            return false;
        }
    }
    return true;
}

static void test_check(int c, const char *const *lst, size_t n,
                       const char *const *expected, size_t expected_len)
{
    size_t len = 0;
    const char **result = sorted_list_sum(lst, n, &len);
    if (!test_equal_strings(result, len, expected, expected_len)) {
        fprintf(stderr, "case %d: got ", c);
        if (len > n) {
            fprintf(stderr, "an invalid length %zu", len);
        } else {
            test_print_strings(result, len);
        }
        fprintf(stderr, ", expected ");
        test_print_strings(expected, expected_len);
        fprintf(stderr, "\n");
        exit(1);
    }
    free(result);
}
