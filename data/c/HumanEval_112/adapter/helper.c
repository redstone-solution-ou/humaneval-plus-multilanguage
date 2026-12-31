static void test_check(int c, const char *s, const char *chars,
                       const char *expected_text, bool expected_palindrome)
{
    struct reverse_delete_result result = reverse_delete(s, chars);

    if (result.text == NULL || strcmp(result.text, expected_text) != 0 ||
        result.is_palindrome != expected_palindrome) {
        fprintf(stderr, "case %d: got { %s%s%s, %s }, expected { \"%s\", %s }\n",
                c,
                result.text ? "\"" : "",
                result.text ? result.text : "NULL",
                result.text ? "\"" : "",
                result.is_palindrome ? "true" : "false",
                expected_text,
                expected_palindrome ? "true" : "false");
        exit(1);
    }
    free(result.text);
}
