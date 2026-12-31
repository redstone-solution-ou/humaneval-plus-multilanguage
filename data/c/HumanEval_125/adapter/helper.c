static void test_print(bool is_count, int64_t count, const char *const *words, size_t len)
{
    if (is_count) {
        fprintf(stderr, "count %lld", (long long)count);
        return;
    }
    fprintf(stderr, "words {");
    for (size_t i = 0; i < len; i++) {
        const char *w = words != NULL ? words[i] : NULL;
        fprintf(stderr, "%s\"%s\"", i > 0 ? ", " : "", w != NULL ? w : "(null)");
    }
    fprintf(stderr, "}");
}

static void test_check(int c, const char *txt, bool is_count, int64_t count,
                       const char *const *words, size_t len)
{
    split_result got = split_words(txt);
    bool ok = got.is_count == is_count;
    if (ok && is_count) {
        ok = got.count == count;
    } else if (ok) {
        ok = got.len == len && (len == 0 || got.words != NULL);
        for (size_t i = 0; ok && i < len; i++) {
            ok = got.words[i] != NULL && strcmp(got.words[i], words[i]) == 0;
        }
    }
    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        test_print(got.is_count, got.count, (const char *const *)got.words, got.len);
        fprintf(stderr, ", expected ");
        test_print(is_count, count, words, len);
        fprintf(stderr, "\n");
        exit(1);
    }
}
