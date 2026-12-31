static void test_check(int c, const char *s, bool expected)
{
    bool result = is_happy(s);
    if (result != expected) {
        fprintf(stderr, "case %d: is_happy returned %s, expected %s\n", c,
                result ? "true" : "false", expected ? "true" : "false");
        exit(1);
    }
}
