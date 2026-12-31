static void test_check(int c, const char *txt, bool expected)
{
    bool result = check_if_last_char_is_a_letter(txt);
    if (result != expected) {
        fprintf(stderr, "case %d: got %s, expected %s\n", c,
                result ? "true" : "false", expected ? "true" : "false");
        exit(1);
    }
}
