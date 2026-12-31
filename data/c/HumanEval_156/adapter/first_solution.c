#include <stdint.h>
#include <stdlib.h>

/*
 * Given a positive integer, obtain its roman numeral equivalent as a string,
 * and return it in lowercase.
 *
 * Restrictions: 1 <= number <= 1000
 *
 * Returns a NUL-terminated string allocated with malloc. The caller owns it
 * and must release it with free.
 *
 * Examples:
 *   int_to_mini_roman(19)  returns "xix"
 *   int_to_mini_roman(152) returns "clii"
 *   int_to_mini_roman(426) returns "cdxxvi"
 */
char *int_to_mini_roman(int64_t number)
{
    static const struct {
        int64_t value;
        const char *symbol;
    } numerals[] = {
        {1000, "m"}, {900, "cm"}, {500, "d"}, {400, "cd"},
        {100, "c"},  {90, "xc"},  {50, "l"},  {40, "xl"},
        {10, "x"},   {9, "ix"},   {5, "v"},   {4, "iv"},
        {1, "i"},
    };
    /* The longest numeral in range is "dccclxxxviii" (888): 12 characters. */
    char *result = malloc(16);
    if (result == NULL) {
        return NULL;
    }

    size_t length = 0;
    if (number >= 1 && number <= 1000) {
        for (size_t i = 0; i < sizeof numerals / sizeof numerals[0]; i++) {
            while (number >= numerals[i].value) {
                for (const char *s = numerals[i].symbol; *s != '\0'; s++) {
                    result[length++] = *s;
                }
                number -= numerals[i].value;
            }
        }
    }
    result[length] = '\0';
    return result;
}
