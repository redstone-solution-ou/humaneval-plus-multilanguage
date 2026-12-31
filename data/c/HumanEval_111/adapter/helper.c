static void test_fail(int c, const letter_count *got, size_t got_len,
                      const char *const *letters, const int64_t *counts, size_t n)
{
    fprintf(stderr, "case %d: got {", c);
    if (got == NULL && got_len > 0) {
        fprintf(stderr, "NULL with length %zu", got_len);
    } else {
        for (size_t i = 0; i < got_len; i++) {
            fprintf(stderr, "%s\"%.5s\": %lld", i ? ", " : "",
                    got[i].letter, (long long)got[i].count);
        }
    }
    fprintf(stderr, "}, expected {");
    for (size_t i = 0; i < n; i++) {
        fprintf(stderr, "%s\"%s\": %lld", i ? ", " : "",
                letters[i], (long long)counts[i]);
    }
    fprintf(stderr, "}\n");
    exit(1);
}

/* The entries may come in any order; the expected letters are distinct. */
static void test_check(int c, const char *test, const char *const *letters,
                       const int64_t *counts, size_t n)
{
    size_t got_len = 0;
    letter_count *got = histogram(test, &got_len);
    if (got_len != n || (got == NULL && n > 0)) {
        test_fail(c, got, got_len, letters, counts, n);
    }
    for (size_t i = 0; i < n; i++) {
        bool found = false;
        for (size_t j = 0; j < got_len && !found; j++) {
            found = strncmp(got[j].letter, letters[i], sizeof got[j].letter) == 0
                    && got[j].count == counts[i];
        }
        if (!found) {
            test_fail(c, got, got_len, letters, counts, n);
        }
    }
    free(got);
}
