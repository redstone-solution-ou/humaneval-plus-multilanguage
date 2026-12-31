static void test_print_list(const int64_t *items, size_t len)
{
    if (items == NULL && len > 0) {
        fprintf(stderr, "NULL (length %zu)", len);
        return;
    }
    fprintf(stderr, "[");
    for (size_t i = 0; i < len; i++) {
        fprintf(stderr, "%s%lld", i > 0 ? ", " : "", (long long)items[i]);
    }
    fprintf(stderr, "]");
}

static void test_check(int c, const char *paren_string, const int64_t *expected, size_t expected_len)
{
    size_t len = 0;
    int64_t *result = parse_nested_parens(paren_string, &len);
    bool ok = len == expected_len && (result != NULL || len == 0);
    for (size_t i = 0; ok && i < len; i++) {
        ok = result[i] == expected[i];
    }
    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        test_print_list(result, len);
        fprintf(stderr, ", expected ");
        test_print_list(expected, expected_len);
        fprintf(stderr, "\n");
        exit(1);
    }
    free(result);
}
