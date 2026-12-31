static void test_print_string(const char *s)
{
    if (s == NULL) {
        fprintf(stderr, "NULL");
    } else {
        fprintf(stderr, "\"%s\"", s);
    }
}

static void test_check(int c, const char *const strings[], size_t count, const char *expected)
{
    const char *result = longest(strings, count);
    bool ok;

    if (result == NULL || expected == NULL) {
        ok = result == NULL && expected == NULL;
    } else {
        ok = strcmp(result, expected) == 0;
    }
    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        test_print_string(result);
        fprintf(stderr, ", expected ");
        test_print_string(expected);
        fprintf(stderr, "\n");
        exit(1);
    }
}
