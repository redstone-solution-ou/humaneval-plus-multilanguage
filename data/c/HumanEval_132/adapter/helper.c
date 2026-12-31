static void test_check(int c, const char *string, bool expected)
{
    bool result = is_nested(string);
    if (result != expected) {
        fprintf(stderr, "case %d: is_nested(\"%s\") returned %s, expected %s\n",
                c, string, result ? "true" : "false",
                expected ? "true" : "false");
        exit(1);
    }
}
