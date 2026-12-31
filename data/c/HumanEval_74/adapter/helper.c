static void test_print_list(const char *const *lst, size_t n)
{
    if (lst == NULL && n > 0) {
        fprintf(stderr, "NULL (length %zu)", n);
        return;
    }
    fputc('{', stderr);
    for (size_t i = 0; i < n; i++) {
        if (i > 0) {
            fputs(", ", stderr);
        }
        if (lst[i] == NULL) {
            fputs("NULL", stderr);
        } else {
            fprintf(stderr, "\"%s\"", lst[i]);
        }
    }
    fputc('}', stderr);
}

static bool test_equal_lists(const char *const *a, size_t na,
                             const char *const *b, size_t nb)
{
    if (na != nb) {
        return false;
    }
    if (na == 0) {
        return true;
    }
    if (a == NULL || b == NULL) {
        return false;
    }
    for (size_t i = 0; i < na; i++) {
        if (a[i] == NULL || b[i] == NULL || strcmp(a[i], b[i]) != 0) {
            return false;
        }
    }
    return true;
}

static void test_check(int c, const char *const *lst1, size_t len1,
                       const char *const *lst2, size_t len2,
                       const char *const *expected, size_t expected_len)
{
    size_t result_len = 0;
    const char *const *result = total_match(lst1, len1, lst2, len2, &result_len);
    if (!test_equal_lists(result, result_len, expected, expected_len)) {
        fprintf(stderr, "case %d: got ", c);
        test_print_list(result, result_len);
        fputs(", expected ", stderr);
        test_print_list(expected, expected_len);
        fputc('\n', stderr);
        exit(1);
    }
}
