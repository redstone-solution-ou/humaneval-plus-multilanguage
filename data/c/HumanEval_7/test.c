#include "solution.c"
#include <math.h>
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static void test_print_strings(const char *const *items, size_t n)
{
    if (items == NULL && n > 0) {
        fprintf(stderr, "NULL (count %zu)", n);
        return;
    }
    fputc('{', stderr);
    for (size_t i = 0; i < n; i++) {
        if (i > 0) {
            fputs(", ", stderr);
        }
        if (items[i] == NULL) {
            fputs("NULL", stderr);
        } else {
            fprintf(stderr, "\"%s\"", items[i]);
        }
    }
    fputc('}', stderr);
}

static void test_check(int c, const char *const *strings, size_t count, const char *substring,
                       const char *const *expected, size_t expected_count)
{
    size_t got_count = 0;
    const char **got = filter_by_substring(strings, count, substring, &got_count);

    bool ok = got_count == expected_count && (got != NULL || expected_count == 0);
    for (size_t i = 0; ok && i < expected_count; i++) {
        ok = got[i] != NULL && strcmp(got[i], expected[i]) == 0;
    }
    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        if (got_count > count) {
            fprintf(stderr, "an array with invalid count %zu", got_count);
        } else {
            test_print_strings((const char *const *)got, got_count);
        }
        fputs(", expected ", stderr);
        test_print_strings(expected, expected_count);
        fputc('\n', stderr);
        exit(1);
    }
    free(got);
}

static void hep_chunk_0000(void) {
    test_check(0, (const char *[]){0}, 0, "john", (const char *[]){0}, 0);
    printf("ok 0 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(1, (const char *[]){"xxx", "asd", "xxy", "john doe", "xxxAAA", "xxx"}, 6, "xxx", (const char *[]){"xxx", "xxxAAA", "xxx"}, 3);
    printf("ok 1 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(2, (const char *[]){"xxx", "asd", "aaaxxy", "john doe", "xxxAAA", "xxx"}, 6, "xx", (const char *[]){"xxx", "aaaxxy", "xxxAAA", "xxx"}, 4);
    printf("ok 2 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(3, (const char *[]){"grunt", "trumpet", "prune", "gruesome"}, 4, "run", (const char *[]){"grunt", "prune"}, 2);
    printf("ok 3 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(4, (const char *[]){"banana", "apple", "kiwi", "peach"}, 4, "a", (const char *[]){"banana", "apple", "peach"}, 3);
    printf("ok 4 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(5, (const char *[]){"hello", "world", "python", "numpy", "pandas"}, 5, "py", (const char *[]){"python", "numpy"}, 2);
    printf("ok 5 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(6, (const char *[]){0}, 0, "", (const char *[]){0}, 0);
    printf("ok 6 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(7, (const char *[]){"abc", "bcd", "cbd", "dbc", "cda"}, 5, "bc", (const char *[]){"abc", "bcd", "dbc"}, 3);
    printf("ok 7 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(8, (const char *[]){"a", "ab", "abc", "abcd", "abcde", "bcde", "cde"}, 7, "cd", (const char *[]){"abcd", "abcde", "bcde", "cde"}, 4);
    printf("ok 8 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(9, (const char *[]){"123", "456", "789", "101112"}, 4, "12", (const char *[]){"123", "101112"}, 2);
    printf("ok 9 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(10, (const char *[]){"cat", "dog", "elephant", "rhinoceros", "seagull"}, 5, "e", (const char *[]){"elephant", "rhinoceros", "seagull"}, 3);
    printf("ok 10 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(11, (const char *[]){"supercalifragilisticexpialidocious", "antidisestablishmentarianism", "floccinaucinihilipilification"}, 3, "ili", (const char *[]){"supercalifragilisticexpialidocious", "floccinaucinihilipilification"}, 2);
    printf("ok 11 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(12, (const char *[]){"moon", "stars", "sun", "planets"}, 4, "s", (const char *[]){"stars", "sun", "planets"}, 3);
    printf("ok 12 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(13, (const char *[]){"earth", "mars", "jupiter", "saturn", "uranus"}, 5, "s", (const char *[]){"mars", "saturn", "uranus"}, 3);
    printf("ok 13 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(14, (const char *[]){"hello", "world", "python", "numpy", "pandas", "numpy"}, 6, "py", (const char *[]){"python", "numpy", "numpy"}, 3);
    printf("ok 14 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(15, (const char *[]){"supercalifragilisticexpialidocious", "antidisestablishmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion"}, 4, "ili", (const char *[]){"supercalifragilisticexpialidocious", "floccinaucinihilipilification", "floccinaucinihilipilificatnion"}, 3);
    printf("ok 15 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(16, (const char *[]){"hello", "world", "python", "numpy", "pandas"}, 5, "antidisestablishmentarianismpy", (const char *[]){0}, 0);
    printf("ok 16 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(17, (const char *[]){"supercalifragilisticexpialidocious", "antidisestablishmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion"}, 4, "ili12", (const char *[]){0}, 0);
    printf("ok 17 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(18, (const char *[]){"supercalifragilisticexpialidocious", "antidisesshmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion"}, 5, "ili", (const char *[]){"supercalifragilisticexpialidocious", "floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion"}, 4);
    printf("ok 18 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(19, (const char *[]){"supercalifragilisticexpialidocious", "sun", "floccinaucinihilipilificatioearthn"}, 3, "ili", (const char *[]){"supercalifragilisticexpialidocious", "floccinaucinihilipilificatioearthn"}, 2);
    printf("ok 19 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(20, (const char *[]){"123", "456", "789", "101112"}, 4, "122", (const char *[]){0}, 0);
    printf("ok 20 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(21, (const char *[]){"supercalifragilisticexpialidocious", "antidisestablishementarianism", "floccinaucinihilipilification"}, 3, "ili", (const char *[]){"supercalifragilisticexpialidocious", "floccinaucinihilipilification"}, 2);
    printf("ok 21 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(22, (const char *[]){"abc", "bcd", "cbd", "dbc", "cda", "cfloccinaucinihilipilificatilinionda"}, 6, "bc", (const char *[]){"abc", "bcd", "dbc"}, 3);
    printf("ok 22 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(23, (const char *[]){"earth", "mars", "jupiter", "saturn", "uranus"}, 5, "numpuranusys", (const char *[]){0}, 0);
    printf("ok 23 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(24, (const char *[]){"supercalifragilisticexpialidocious", "antidisestablishementarianism", "floccinaucinihilipilification", "supercalifragilisticexpialidocious"}, 4, "ili", (const char *[]){"supercalifragilisticexpialidocious", "floccinaucinihilipilification", "supercalifragilisticexpialidocious"}, 3);
    printf("ok 24 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(25, (const char *[]){"hello", "world", "python", "numpy", "pandas"}, 5, "antidisestablishmentariasaturnnismpy", (const char *[]){0}, 0);
    printf("ok 25 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(26, (const char *[]){"supercalifragilisticexpialidocious", "antidisesshmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion", "floccinaucinihilipilifi101112cation"}, 6, "ili", (const char *[]){"supercalifragilisticexpialidocious", "floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion", "floccinaucinihilipilifi101112cation"}, 5);
    printf("ok 26 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(27, (const char *[]){"supercalifragilisticexpialidocious", "antidisestablishmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion"}, 4, "floccinaucinihilipilificatioearthn", (const char *[]){0}, 0);
    printf("ok 27 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(28, (const char *[]){"hello", "world", "python", "numpy", "s"}, 5, "antidisestablishmentariasaturnnismpy", (const char *[]){0}, 0);
    printf("ok 28 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(29, (const char *[]){"hello", "world", "python", "numpy"}, 4, "antidisestablishmentarianismpy", (const char *[]){0}, 0);
    printf("ok 29 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(30, (const char *[]){"antidisesshmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion"}, 4, "ili", (const char *[]){"floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion"}, 3);
    printf("ok 30 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(31, (const char *[]){"hello", "world", "python", "numpy", "pandas", "numpy"}, 6, "antidisestablishmentarianismpy", (const char *[]){0}, 0);
    printf("ok 31 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(32, (const char *[]){"abc", "bcd", "cbd", "dbc", "cda", "cfloccinaucinihilipilificatilinionda", "dcbd"}, 7, "bbc", (const char *[]){0}, 0);
    printf("ok 32 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(33, (const char *[]){"abc", "bcd", "cbd", "dbc", "cda", "cfloccinaucinihilipilificatilinionda", "dcbd", "cfloaccinaucinihilipilificatilinionda"}, 8, "bbc", (const char *[]){0}, 0);
    printf("ok 33 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(34, (const char *[]){"123", "456", "789", "101112", "456"}, 5, "12", (const char *[]){"123", "101112"}, 2);
    printf("ok 34 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(35, (const char *[]){"Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"}, 7, "an", (const char *[]){"San Francisco"}, 1);
    printf("ok 35 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(36, (const char *[]){"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"}, 4, "ox", (const char *[]){"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs"}, 2);
    printf("ok 36 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(37, (const char *[]){"The cat in the hat", "Green eggs and ham", "One fish two fish", "Red fish blue fish"}, 4, "fish", (const char *[]){"One fish two fish", "Red fish blue fish"}, 2);
    printf("ok 37 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(38, (const char *[]){"The Shawshank Redemption", "The Godfather", "The Dark Knight", "The Lord of the Rings", "Star Wars", "Inception", "Forrest Gump"}, 7, "he", (const char *[]){"The Shawshank Redemption", "The Godfather", "The Dark Knight", "The Lord of the Rings"}, 4);
    printf("ok 38 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(39, (const char *[]){"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."}, 5, "equal.", (const char *[]){"I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."}, 2);
    printf("ok 39 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(40, (const char *[]){"abcdefg"}, 1, "", (const char *[]){"abcdefg"}, 1);
    printf("ok 40 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(41, (const char *[]){"abc(d)e", "ba%cd", "cde", "array", "12345"}, 5, "(d)", (const char *[]){"abc(d)e"}, 1);
    printf("ok 41 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(42, (const char *[]){"wsrefgtrh", "zxyvtru", "asxwaqzx", "kjbncxz"}, 4, "tr", (const char *[]){"wsrefgtrh", "zxyvtru"}, 2);
    printf("ok 42 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(43, (const char *[]){"The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump"}, 7, " ", (const char *[]){"The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump"}, 7);
    printf("ok 43 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(44, (const char *[]){"The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump", " Inception     "}, 8, " ", (const char *[]){"The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump", " Inception     "}, 8);
    printf("ok 44 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(45, (const char *[]){"Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"}, 8, "an", (const char *[]){"San Francisco"}, 1);
    printf("ok 45 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(46, (const char *[]){"Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"}, 7, "York", (const char *[]){"New York City"}, 1);
    printf("ok 46 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(47, (const char *[]){"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"}, 4, "oConstitutionx", (const char *[]){0}, 0);
    printf("ok 47 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(48, (const char *[]){"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz"}, 3, "created", (const char *[]){0}, 0);
    printf("ok 48 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(49, (const char *[]){"Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz"}, 2, "creeated", (const char *[]){0}, 0);
    printf("ok 49 HEP_OK_TOKEN\n"); fflush(stdout);
}

static void hep_chunk_0001(void) {
    test_check(50, (const char *[]){"abcdefg"}, 1, "universally", (const char *[]){0}, 0);
    printf("ok 50 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(51, (const char *[]){"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz"}, 3, "creataed", (const char *[]){0}, 0);
    printf("ok 51 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(52, (const char *[]){"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""}, 6, "equal.", (const char *[]){"I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""}, 3);
    printf("ok 52 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(53, (const char *[]){"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."}, 5, "ordain", (const char *[]){"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America."}, 1);
    printf("ok 53 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(54, (const char *[]){"abcdefg", "abcdefg"}, 2, "universally", (const char *[]){0}, 0);
    printf("ok 54 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(55, (const char *[]){"Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"}, 7, "nan", (const char *[]){0}, 0);
    printf("ok 55 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(56, (const char *[]){"Washington", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"}, 6, "nan", (const char *[]){0}, 0);
    printf("ok 56 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(57, (const char *[]){"Washington", "The cat in the hat", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"}, 8, "nation,", (const char *[]){0}, 0);
    printf("ok 57 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(58, (const char *[]){"Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"}, 7, "nabc(d)e", (const char *[]){0}, 0);
    printf("ok 58 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(59, (const char *[]){"abcdeits"}, 1, "universally", (const char *[]){0}, 0);
    printf("ok 59 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(60, (const char *[]){"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."}, 5, "equ", (const char *[]){"I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."}, 2);
    printf("ok 60 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(61, (const char *[]){"abcdefg", "abcdefg"}, 2, "upromoteniversally", (const char *[]){0}, 0);
    printf("ok 61 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(62, (const char *[]){"The cat in the hat", "Green eggs and ham", "One fish two fish", "Red fish blue fish"}, 4, "ffis", (const char *[]){0}, 0);
    printf("ok 62 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(63, (const char *[]){"Washington", "New York City", "Los Angeles", "San Francisco", "Miami", "Washington"}, 6, "nabc(d)e", (const char *[]){0}, 0);
    printf("ok 63 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(64, (const char *[]){"abcdefg", "abcdefg", "abcdefg"}, 3, "universally", (const char *[]){0}, 0);
    printf("ok 64 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(65, (const char *[]){"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"}, 4, "oConstituti", (const char *[]){0}, 0);
    printf("ok 65 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(66, (const char *[]){"Washington", "New York Ciity", "The cat in the hat", "New York City", "Boston", "Los Angeles", "Miami", "Washington"}, 8, "nation,", (const char *[]){0}, 0);
    printf("ok 66 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(67, (const char *[]){"Pack my box with five dozen liqugor jugs", "The quick brown fox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz"}, 5, "created", (const char *[]){0}, 0);
    printf("ok 67 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(68, (const char *[]){"Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"}, 7, "want", (const char *[]){0}, 0);
    printf("ok 68 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(69, (const char *[]){"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Pack my box with five dozen lisevenquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"}, 5, "ox", (const char *[]){"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Pack my box with five dozen lisevenquor jugs"}, 3);
    printf("ok 69 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(70, (const char *[]){"The q uick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"}, 4, "oConstitutionx", (const char *[]){0}, 0);
    printf("ok 70 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(71, (const char *[]){"The quick brown fox jumps over the lazy dog", "San Francisco", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"}, 5, "oConstitutionx", (const char *[]){0}, 0);
    printf("ok 71 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(72, (const char *[]){0}, 0, "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", (const char *[]){0}, 0);
    printf("ok 72 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(73, (const char *[]){"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Pack my box with five dozen lisevenquor jugs", "forth", "Jackdaws love my big sphinx of quartz"}, 5, "ox", (const char *[]){"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Pack my box with five dozen lisevenquor jugs"}, 3);
    printf("ok 73 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(74, (const char *[]){"Washington", "New York City", "Los Angeles", "San Francisco", "zebras", "Washington"}, 6, "nabc(d)e", (const char *[]){0}, 0);
    printf("ok 74 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(75, (const char *[]){"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""}, 6, "eaqual.", (const char *[]){0}, 0);
    printf("ok 75 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(76, (const char *[]){0}, 0, "universally", (const char *[]){0}, 0);
    printf("ok 76 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(77, (const char *[]){"Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington", "Miami"}, 8, "want", (const char *[]){0}, 0);
    printf("ok 77 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(78, (const char *[]){"Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"}, 7, "New York Citywant", (const char *[]){0}, 0);
    printf("ok 78 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(79, (const char *[]){0}, 0, "Star", (const char *[]){0}, 0);
    printf("ok 79 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(80, (const char *[]){"The Shawshank Redemption", "The Godfather", "The Dark Knight", "The Lord of the Rings", "Star Wars", "Inception", "universally"}, 7, "he", (const char *[]){"The Shawshank Redemption", "The Godfather", "The Dark Knight", "The Lord of the Rings"}, 4);
    printf("ok 80 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(81, (const char *[]){"Washington", "cRedemptionread", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"}, 8, "nation,", (const char *[]){0}, 0);
    printf("ok 81 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(82, (const char *[]){"abcgdefg", "aasxwaqzxbcdefg", "want", "abcdefg", "abcdefg", "abcdefg"}, 6, "universally", (const char *[]){0}, 0);
    printf("ok 82 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(83, (const char *[]){"Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"}, 7, "New York Citywan", (const char *[]){0}, 0);
    printf("ok 83 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(84, (const char *[]){"Washington", "New York City", "nWashington", "Los Angeles", "San Francisco", "zebras", "Washington"}, 7, "nabc(d)e", (const char *[]){0}, 0);
    printf("ok 84 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(85, (const char *[]){"abcdeits"}, 1, "fortune,", (const char *[]){0}, 0);
    printf("ok 85 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(86, (const char *[]){"B\"Weoston", "Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"}, 8, "York", (const char *[]){"New York City"}, 1);
    printf("ok 86 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(87, (const char *[]){"abcgdefg", "aasxwaqzxbcdefg", "want", "abcdefg", "abcdefg", "abcdefg"}, 6, "box", (const char *[]){0}, 0);
    printf("ok 87 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(88, (const char *[]){"peoplbige", "abcdefg", "abcdefg"}, 3, "universally", (const char *[]){0}, 0);
    printf("ok 88 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(89, (const char *[]){"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."}, 5, "for", (const char *[]){"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."}, 3);
    printf("ok 89 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(90, (const char *[]){"Pack my box with five dozen liqugor jugs", "The quick brown fkjbncxzox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz", "Jackdaws love my big sphinx of quartz"}, 6, "createdd", (const char *[]){0}, 0);
    printf("ok 90 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(91, (const char *[]){"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."}, 5, "Citywan", (const char *[]){0}, 0);
    printf("ok 91 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(92, (const char *[]){"The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump"}, 7, "nation", (const char *[]){0}, 0);
    printf("ok 92 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(93, (const char *[]){"Washington", "DC", "New York City", "ton", "Boston", "Los Angeles", "San Francisco", "Miami"}, 8, "York", (const char *[]){"New York City"}, 1);
    printf("ok 93 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(94, (const char *[]){"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz"}, 3, "tthese", (const char *[]){0}, 0);
    printf("ok 94 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(95, (const char *[]){"The quick brown fox jumps over the lazy dog", "San Francisco", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"}, 5, "oConstitStar Warsutionx", (const char *[]){0}, 0);
    printf("ok 95 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(96, (const char *[]){"Washington", "New York City", "Los Angeles", "San Francisco", "Miami", "Washington"}, 6, "nab(((The Dark Knightdthese)cc(d)e", (const char *[]){0}, 0);
    printf("ok 96 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(97, (const char *[]){"Washington", "New York City", "San Francisco", "Miami", "New York Cicreateddty", "Washington", "New York Cicreateddty"}, 7, "nabc(d)e", (const char *[]){0}, 0);
    printf("ok 97 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(98, (const char *[]){"Washington", "MMiami", "New York City", "San Francisco", "Miami", "New York Cicreateddty", "Washington", "New York Cicreateddty"}, 8, "nabc(d)e", (const char *[]){0}, 0);
    printf("ok 98 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(99, (const char *[]){"an", "abcdeits"}, 2, "universally", (const char *[]){0}, 0);
    printf("ok 99 HEP_OK_TOKEN\n"); fflush(stdout);
}

static void hep_chunk_0002(void) {
    test_check(100, (const char *[]){"The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump"}, 7, " l.", (const char *[]){0}, 0);
    printf("ok 100 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(101, (const char *[]){"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States oef America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."}, 5, "City", (const char *[]){0}, 0);
    printf("ok 101 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(102, (const char *[]){"th"}, 1, "(((The Dark Knightdtmeaninghese)", (const char *[]){0}, 0);
    printf("ok 102 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(103, (const char *[]){"abcdefg", "abcdefg", "abcdefg"}, 3, "univerhavely", (const char *[]){0}, 0);
    printf("ok 103 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(104, (const char *[]){"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""}, 6, "Star Wars", (const char *[]){0}, 0);
    printf("ok 104 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(105, (const char *[]){"daft", "UEZ", "(((The Dark Knightdthese)", "of", "New York Ciitypcerfefct"}, 5, "RRed fish blue fish", (const char *[]){0}, 0);
    printf("ok 105 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(106, (const char *[]){"Pack my box with five dozen liqugor jugs", "The quick brown fkjbncxzox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz"}, 5, "The quick b over the lazy dog", (const char *[]){0}, 0);
    printf("ok 106 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(107, (const char *[]){"The quick brown fox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz", "The quick brown fox jumps ove  zy dog"}, 5, "oxx", (const char *[]){0}, 0);
    printf("ok 107 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(108, (const char *[]){"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.", "To be or not to be, that is the question."}, 6, "ordain", (const char *[]){"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America."}, 1);
    printf("ok 108 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(109, (const char *[]){"Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington", "Miami"}, 8, "daft", (const char *[]){0}, 0);
    printf("ok 109 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(110, (const char *[]){"Pack my box with five dozen liqugor jugs", "The quick brown fox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Redemption"}, 5, "created", (const char *[]){0}, 0);
    printf("ok 110 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(111, (const char *[]){"Washington", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"}, 6, "nann", (const char *[]){0}, 0);
    printf("ok 111 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(112, (const char *[]){"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz", "Pack my box with five dozen liquor jugs"}, 4, "createt", (const char *[]){0}, 0);
    printf("ok 112 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(113, (const char *[]){"Washington", "MMiami", "New York City", "San Francisco", "Miami", "New York Cicreateddty", "Washington", "New York Cicreateddty"}, 8, "nabc)e", (const char *[]){0}, 0);
    printf("ok 113 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(114, (const char *[]){"The Shawshank Redemption", "The Godfather", "The Lord of the Rings", "Star Wars", "Inception", "Forrest Gump"}, 6, "he", (const char *[]){"The Shawshank Redemption", "The Godfather", "The Lord of the Rings"}, 3);
    printf("ok 114 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(115, (const char *[]){"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Pack my box with five dozen lisevenquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"}, 5, "quiickox", (const char *[]){0}, 0);
    printf("ok 115 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(116, (const char *[]){"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz"}, 3, "propmtr", (const char *[]){0}, 0);
    printf("ok 116 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(117, (const char *[]){"The quick brown fox jumps over tPacFour score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are crzyeated equal.he lazy dog", "San Francisco", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"}, 5, "oConstittutionx", (const char *[]){0}, 0);
    printf("ok 117 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(118, (const char *[]){"Thee quick brown fox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz", "The quick brown fox jumps ove  zy dog"}, 5, "oxxNew York Citywan", (const char *[]){0}, 0);
    printf("ok 118 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(119, (const char *[]){0}, 0, "abc", (const char *[]){0}, 0);
    printf("ok 119 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(120, (const char *[]){0}, 0, "substring", (const char *[]){0}, 0);
    printf("ok 120 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(121, (const char *[]){"", "", ""}, 3, "substring", (const char *[]){0}, 0);
    printf("ok 121 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(122, (const char *[]){"substring", "substring", "substring"}, 3, "substring", (const char *[]){"substring", "substring", "substring"}, 3);
    printf("ok 122 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(123, (const char *[]){"string", "bingo", "frost", "parka"}, 4, "substring", (const char *[]){0}, 0);
    printf("ok 123 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(124, (const char *[]){"", "", ""}, 3, "", (const char *[]){"", "", ""}, 3);
    printf("ok 124 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(125, (const char *[]){"", "a", "", "b"}, 4, "", (const char *[]){"", "a", "", "b"}, 4);
    printf("ok 125 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(126, (const char *[]){""}, 1, "", (const char *[]){""}, 1);
    printf("ok 126 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(127, (const char *[]){"abc", "bcd", "cde", "def"}, 4, "a", (const char *[]){"abc"}, 1);
    printf("ok 127 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(128, (const char *[]){"The Godfather", "The Dark Knight", "The Lord of the Rings", "Star Wars", "posterity,", "Forrest Gump"}, 6, "he", (const char *[]){"The Godfather", "The Dark Knight", "The Lord of the Rings"}, 3);
    printf("ok 128 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(129, (const char *[]){"abcdefg"}, 1, "form", (const char *[]){0}, 0);
    printf("ok 129 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(130, (const char *[]){0}, 0, "Green", (const char *[]){0}, 0);
    printf("ok 130 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(131, (const char *[]){"The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"}, 4, "tranquility,ox", (const char *[]){0}, 0);
    printf("ok 131 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(132, (const char *[]){"abcdefg"}, 1, "fom", (const char *[]){0}, 0);
    printf("ok 132 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(133, (const char *[]){"Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"}, 7, "liberty", (const char *[]){0}, 0);
    printf("ok 133 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(134, (const char *[]){"The Godfather", "The Dark Knight", "The Lord of the Rings", "union,", "posterity,", "Forrest Gump", "union,"}, 7, "h", (const char *[]){"The Godfather", "The Dark Knight", "The Lord of the Rings"}, 3);
    printf("ok 134 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(135, (const char *[]){"abcdefg", "abcdefg"}, 2, "m", (const char *[]){0}, 0);
    printf("ok 135 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(136, (const char *[]){"fom", "abcdefg"}, 2, "fom", (const char *[]){"fom"}, 1);
    printf("ok 136 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(137, (const char *[]){"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."}, 5, "eqal.", (const char *[]){0}, 0);
    printf("ok 137 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(138, (const char *[]){"abcdbefg"}, 1, "form", (const char *[]){0}, 0);
    printf("ok 138 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(139, (const char *[]){"abbcdefg", "fom", "abcdefg"}, 3, "fom", (const char *[]){"fom"}, 1);
    printf("ok 139 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(140, (const char *[]){"The Shawshank Redemption", "The Godfather", "The Dark Knight", "Star Wars", "Inception", "Forrest Gump"}, 6, "he", (const char *[]){"The Shawshank Redemption", "The Godfather", "The Dark Knight"}, 3);
    printf("ok 140 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(141, (const char *[]){"Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"}, 7, "libertequal.y", (const char *[]){0}, 0);
    printf("ok 141 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(142, (const char *[]){"The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump"}, 7, "Angeles", (const char *[]){0}, 0);
    printf("ok 142 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(143, (const char *[]){"Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "New York City"}, 8, "an", (const char *[]){"San Francisco"}, 1);
    printf("ok 143 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(144, (const char *[]){"The Godfather", "The Dark Knight", "The Lord of the Rings", "Star Wars", "posterity,", "Forrest Gump"}, 6, "h", (const char *[]){"The Godfather", "The Dark Knight", "The Lord of the Rings"}, 3);
    printf("ok 144 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(145, (const char *[]){"Washington", "DC", "New York City", "Boston", "San Francisco", "Miami"}, 6, "libertequal.y", (const char *[]){0}, 0);
    printf("ok 145 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(146, (const char *[]){"abcdefg"}, 1, "fofm", (const char *[]){0}, 0);
    printf("ok 146 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(147, (const char *[]){"Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "New York City"}, 8, "aan", (const char *[]){0}, 0);
    printf("ok 147 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(148, (const char *[]){"The Shawshank Redemption", "The Godfather", "The Dark Knight", "Star Wars", "Inception", "Forrest Gump"}, 6, "hhe", (const char *[]){0}, 0);
    printf("ok 148 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(149, (const char *[]){"abbcdefg", "fom", "abcdefg", "abbcdefg"}, 4, "fom", (const char *[]){"fom"}, 1);
    printf("ok 149 HEP_OK_TOKEN\n"); fflush(stdout);
}

static void hep_chunk_0003(void) {
    test_check(150, (const char *[]){"abcdefg", "abcdefg"}, 2, "To be or not to be, that is the question.", (const char *[]){0}, 0);
    printf("ok 150 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(151, (const char *[]){"The Godfatosacknowlledged,phinxxher", "The Dark Knight", "The Lord of the Rings", "union,", "tranquility,oxunion,", "posterity,", "Forrest Gump", "union,"}, 8, "h", (const char *[]){"The Godfatosacknowlledged,phinxxher", "The Dark Knight", "The Lord of the Rings"}, 3);
    printf("ok 151 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(152, (const char *[]){"osafortune,cknowlledged,p", "abcdefg", "abcdefg"}, 3, "fom", (const char *[]){0}, 0);
    printf("ok 152 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(153, (const char *[]){"The Shawshank Redemption", "The Godfather", "justice,The Dark Knight", "The Lord of the Rings", "and", "Inception", "Forrest Gump"}, 7, "he", (const char *[]){"The Shawshank Redemption", "The Godfather", "justice,The Dark Knight", "The Lord of the Rings"}, 4);
    printf("ok 153 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(154, (const char *[]){"abc(d)e", "ba%cd", "cde", "array", "12345"}, 5, "dozen", (const char *[]){0}, 0);
    printf("ok 154 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(155, (const char *[]){"The Godfather", "The Dark Knight", "DCt", "The Lord of the Rings", "union,", "posterity,", "Forrest Gump", "union,"}, 8, "h", (const char *[]){"The Godfather", "The Dark Knight", "The Lord of the Rings"}, 3);
    printf("ok 155 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(156, (const char *[]){"osafortune,cknowlledged,p", "abcdefg"}, 2, "fom", (const char *[]){0}, 0);
    printf("ok 156 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(157, (const char *[]){"wsrefgtrh", "zxyvtru", "asxwaqzx", "zxyvtConstitutionru", "kjbncxz"}, 5, "tr", (const char *[]){"wsrefgtrh", "zxyvtru"}, 2);
    printf("ok 157 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(158, (const char *[]){"kQEHdzw", "for", "asxwaqzx", "  The Lord of the Rings   ", "Mi", "its", "kZWuN"}, 7, "Green", (const char *[]){0}, 0);
    printf("ok 158 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(159, (const char *[]){"abc(d)e", "ba%cd", "cde", "array", "12345", "12345"}, 6, "Saabc(d)en", (const char *[]){0}, 0);
    printf("ok 159 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(160, (const char *[]){"abc(d)e", "ba%cd", "cde", "array", "dog"}, 5, "doquartuzzen", (const char *[]){0}, 0);
    printf("ok 160 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(161, (const char *[]){"The Shawshank Redemption", "The Godfather", "justice,The Dark Knight", "The Lord of the Rings", "and", "Inception", "Forrest Gump"}, 7, "hhate", (const char *[]){0}, 0);
    printf("ok 161 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(162, (const char *[]){"Washinestablishon", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "New York City"}, 8, "an", (const char *[]){"San Francisco"}, 1);
    printf("ok 162 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(163, (const char *[]){"abcdefg"}, 1, "rtr", (const char *[]){0}, 0);
    printf("ok 163 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(164, (const char *[]){"The Dark Knight", "The Lord of the Rings", "union,", "posterity,", "Forrest Gump", "union,"}, 6, "h", (const char *[]){"The Dark Knight", "The Lord of the Rings"}, 2);
    printf("ok 164 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(165, (const char *[]){"The Godfatosacknowlledged,phinxxher", "The Dark Knight", "The Lord of the Rings", "union,", "tranquility,oxunion,", "posterity,", "Forrest Gump", "union,"}, 8, "ourselvesh", (const char *[]){0}, 0);
    printf("ok 165 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(166, (const char *[]){"Washinestablishon", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "New York City"}, 8, "aan", (const char *[]){0}, 0);
    printf("ok 166 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(167, (const char *[]){"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."}, 5, "eqal.osacknsowlledged,phinxx", (const char *[]){0}, 0);
    printf("ok 167 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(168, (const char *[]){"Washinestablishon", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "DCC", "New York City"}, 9, "an", (const char *[]){"San Francisco"}, 1);
    printf("ok 168 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(169, (const char *[]){"fI have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"om", "abcdefg"}, 2, "fom", (const char *[]){0}, 0);
    printf("ok 169 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(170, (const char *[]){"We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."}, 4, "eqal.", (const char *[]){0}, 0);
    printf("ok 170 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(171, (const char *[]){"Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"}, 7, "nan", (const char *[]){0}, 0);
    printf("ok 171 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(172, (const char *[]){"Washinestablishon", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "DCC", "New York City"}, 9, "Guoxxplibertequal.yan", (const char *[]){0}, 0);
    printf("ok 172 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(173, (const char *[]){0}, 0, "form", (const char *[]){0}, 0);
    printf("ok 173 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(174, (const char *[]){"Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"}, 7, "tranquility,oxunion,doquartuzzen", (const char *[]){0}, 0);
    printf("ok 174 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(175, (const char *[]){"Washington", "DC", "New York CitYy", "Boston", "Los Angeles", "San Francisco", "Miami"}, 7, "liberty", (const char *[]){0}, 0);
    printf("ok 175 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(176, (const char *[]){"abcdefg", "abcdefg"}, 2, "To be or not to be,  that is the question.", (const char *[]){0}, 0);
    printf("ok 176 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(177, (const char *[]){"The Godfather", "The Dark Knight", "The Lord of the Rings", "union,", "pyeathesersrity,", "Forrest Gump", "union,"}, 7, "h", (const char *[]){"The Godfather", "The Dark Knight", "The Lord of the Rings", "pyeathesersrity,"}, 4);
    printf("ok 177 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(178, (const char *[]){"The Shawshank Redemption", "The Godfather", "justice,The Dark Knight", "The Lord of the Rings", "and", "Inception", "Forrest Gump"}, 7, "hhatethThe", (const char *[]){0}, 0);
    printf("ok 178 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(179, (const char *[]){"The Shawshank Redemption", "To be or not to be, that is the quesetion. Godfather", "The Godfather", "justice,The Dark Knight", "The Lord of the Rings", "and", "Inception", "Forrest Gump"}, 8, "hhatetmyhThe", (const char *[]){0}, 0);
    printf("ok 179 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(180, (const char *[]){"osafortune,cknowlledged,p", "abcdefg", "orm", "abcdefg"}, 4, "fom", (const char *[]){0}, 0);
    printf("ok 180 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(181, (const char *[]){"Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"}, 7, "tranquility,oxunion,doquartuzLoszen", (const char *[]){0}, 0);
    printf("ok 181 HEP_OK_TOKEN\n"); fflush(stdout);
}

int main(void) {
    hep_chunk_0000();
    hep_chunk_0001();
    hep_chunk_0002();
    hep_chunk_0003();
    puts("OK");
    return 0;
}
