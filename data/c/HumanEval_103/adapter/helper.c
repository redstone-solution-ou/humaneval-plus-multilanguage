static void test_print(const char *s)
{
    if (s == NULL) {
        fprintf(stderr, "NULL");
    } else {
        fprintf(stderr, "\"%s\"", s);
    }
}

/* expected is NULL when there is no average (n > m). */
static void test_check(int c, int64_t n, int64_t m, const char *expected)
{
    char *result = rounded_avg(n, m);
    bool ok;
    if (result == NULL || expected == NULL) {
        ok = result == NULL && expected == NULL;
    } else {
        ok = strcmp(result, expected) == 0;
    }
    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        test_print(result);
        fprintf(stderr, ", expected ");
        test_print(expected);
        fprintf(stderr, "\n");
        exit(1);
    }
    free(result);
}
