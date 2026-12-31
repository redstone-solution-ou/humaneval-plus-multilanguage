#include <stdlib.h>
#include <string.h>

static const char *const NUMBER_WORDS[10] = {
    "zero", "one", "two", "three", "four",
    "five", "six", "seven", "eight", "nine"
};

/* Return the value of the word of the given length, or -1 if it is invalid. */
static int word_value(const char *word, size_t length)
{
    for (int i = 0; i < 10; i++) {
        if (strlen(NUMBER_WORDS[i]) == length &&
            memcmp(NUMBER_WORDS[i], word, length) == 0) {
            return i;
        }
    }
    return -1;
}

/*
 * The input is a space-delimited string of number words from "zero" to "nine".
 * Valid words are "zero", "one", "two", "three", "four", "five", "six",
 * "seven", "eight" and "nine".
 *
 * Return a new string with the words sorted from the smallest number to the
 * largest, separated by single spaces. An empty input gives an empty string.
 *
 * The result is a null-terminated string allocated with malloc; the caller
 * must free it. The input string is not modified.
 *
 * Example:
 *   sort_numbers("three one five") returns "one three five"
 */
char *sort_numbers(const char *numbers)
{
    size_t counts[10] = {0};
    const char *p = numbers;

    while (*p != '\0') {
        size_t length = strcspn(p, " ");
        if (length > 0) {
            int value = word_value(p, length);
            if (value >= 0) {
                counts[value]++;
            }
            p += length;
        } else {
            p++;
        }
    }

    /* The sorted words never need more space than the input. */
    char *result = malloc(strlen(numbers) + 1);
    if (result == NULL) {
        return NULL;
    }

    size_t used = 0;
    for (int i = 0; i < 10; i++) {
        size_t length = strlen(NUMBER_WORDS[i]);
        for (size_t k = 0; k < counts[i]; k++) {
            if (used > 0) {
                result[used++] = ' ';
            }
            memcpy(result + used, NUMBER_WORDS[i], length);
            used += length;
        }
    }
    result[used] = '\0';
    return result;
}
