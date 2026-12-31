static void test_check(int c, const char *s0, const char *s1, bool expected)
{
    bool result = same_chars(s0, s1);
    if (result != expected) {
        fprintf(stderr, "case %d: got %s, expected %s\n", c,
                result ? "true" : "false", expected ? "true" : "false");
        exit(1);
    }
}
