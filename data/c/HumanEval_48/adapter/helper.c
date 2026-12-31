static void test_check(int c, const char *text, bool expected)
{
    bool result = is_palindrome(text);
    if (result != expected) {
        fprintf(stderr, "case %d: is_palindrome(\"%s\") returned %s, expected %s\n",
                c, text, result ? "true" : "false", expected ? "true" : "false");
        exit(1);
    }
}
