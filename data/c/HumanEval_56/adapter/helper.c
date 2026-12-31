static void test_check(int c, const char *brackets, bool expected)
{
    bool result = correct_bracketing(brackets);
    if (result != expected) {
        fprintf(stderr, "case %d: correct_bracketing(\"%s\") returned %s, expected %s\n",
                c, brackets, result ? "true" : "false", expected ? "true" : "false");
        exit(1);
    }
}
