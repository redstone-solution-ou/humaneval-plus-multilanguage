static void test_check(int c, const char *x, const char *n, bool expected)
{
    bool result = simplify(x, n);
    if (result != expected) {
        fprintf(stderr, "case %d: simplify(\"%s\", \"%s\") returned %s, expected %s\n",
                c, x, n, result ? "true" : "false", expected ? "true" : "false");
        exit(1);
    }
}
