static void test_check(int c, const char *a, const char *b, bool expected)
{
    bool result = cycpattern_check(a, b);
    if (result != expected) {
        fprintf(stderr, "case %d: got %s, expected %s\n", c,
                result ? "true" : "false", expected ? "true" : "false");
        exit(1);
    }
}
