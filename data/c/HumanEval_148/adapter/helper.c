static void test_print_list(const char *const *items, size_t len)
{
    if (items == NULL && len > 0) {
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

static bool test_equal(const char *const *a, size_t a_len,
                       const char *const *b, size_t b_len)
{
    if (a_len != b_len) {
        return false;
    }
    if (a_len > 0 && a == NULL) {
        return false;
    }
    for (size_t i = 0; i < a_len; i++) {
        if (a[i] == NULL || strcmp(a[i], b[i]) != 0) {
            return false;
        }
    }
    return true;
}

static void test_check(int c, const char *planet1, const char *planet2,
                       const char *const *expected, size_t expected_len)
{
    size_t len = 0;
    const char **result = bf(planet1, planet2, &len);
    if (!test_equal((const char *const *)result, len, expected, expected_len)) {
        fprintf(stderr, "case %d: got ", c);
        test_print_list((const char *const *)result, len);
        fprintf(stderr, ", expected ");
        test_print_list(expected, expected_len);
        fprintf(stderr, "\n");
        exit(1);
    }
    free(result);
}
