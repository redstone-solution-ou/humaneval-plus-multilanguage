static void test_check(int c, const char *string, bool expected)
{
    bool result = prime_length(string);
    if (result != expected) {
        fprintf(stderr, "case %d: got %s, expected %s\n", c,
                result ? "true" : "false", expected ? "true" : "false");
        exit(1);
    }
}
