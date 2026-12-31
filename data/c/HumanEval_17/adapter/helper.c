#include <inttypes.h>

static void test_print_array(const int64_t *items, size_t len)
{
    fprintf(stderr, "[");
    if (items != NULL) {
        for (size_t i = 0; i < len; i++) {
            fprintf(stderr, "%s%" PRId64, i > 0 ? ", " : "", items[i]);
        }
    }
    fprintf(stderr, "]");
}

static void test_check(int c, const char *music_string, const int64_t *expected, size_t expected_len)
{
    size_t len = 0;
    int64_t *result = parse_music(music_string, &len);

    bool ok = len == expected_len && (len == 0 || result != NULL);
    for (size_t i = 0; ok && i < len; i++) {
        ok = result[i] == expected[i];
    }

    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        if (result == NULL && len > 0) {
            fprintf(stderr, "NULL");
        } else {
            test_print_array(result, len);
        }
        fprintf(stderr, " (length %zu), expected ", len);
        test_print_array(expected, expected_len);
        fprintf(stderr, " (length %zu)\n", expected_len);
        exit(1);
    }
    free(result);
}
