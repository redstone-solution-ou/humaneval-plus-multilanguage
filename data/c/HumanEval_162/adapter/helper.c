static void test_print_str(const char *s)
{
    if (s == NULL) {
        fprintf(stderr, "NULL");
    } else {
        fprintf(stderr, "\"%s\"", s);
    }
}

static void test_check(int c, const char *text, const char *expected)
{
    char *result = string_to_md5(text);
    bool ok;
    if (result == NULL || expected == NULL) {
        ok = result == NULL && expected == NULL;
    } else {
        ok = strcmp(result, expected) == 0;
    }
    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        test_print_str(result);
        fprintf(stderr, ", expected ");
        test_print_str(expected);
        fprintf(stderr, "\n");
        exit(1);
    }
    free(result);
}
