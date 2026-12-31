static void test_check(int c, const char *sentence, const char *expected)
{
    char *result = words_in_sentence(sentence);
    if (result == NULL) {
        fprintf(stderr, "case %d: got NULL, expected \"%s\"\n", c, expected);
        exit(1);
    }
    if (strcmp(result, expected) != 0) {
        fprintf(stderr, "case %d: got \"%s\", expected \"%s\"\n", c, result, expected);
        exit(1);
    }
    free(result);
}
