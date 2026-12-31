#include <stdlib.h>
#include <string.h>

static char encode_char(char ch)
{
    if (ch >= 'a' && ch <= 'z') {
        ch = (char)(ch - 'a' + 'A');
    } else if (ch >= 'A' && ch <= 'Z') {
        ch = (char)(ch - 'A' + 'a');
    }

    switch (ch) {
    case 'a': case 'e': case 'i': case 'o': case 'u':
    case 'A': case 'E': case 'I': case 'O': case 'U':
        return (char)(ch + 2);
    default:
        return ch;
    }
}

/*
 * Encodes a message: swaps the case of all letters, and replaces each vowel
 * in the message with the letter that appears 2 places ahead of that vowel
 * in the English alphabet.
 * Assume only letters; any other character, such as a space, is kept as is.
 *
 * message is a null-terminated string and must not be modified.
 * Returns a newly allocated null-terminated string (malloc), which the caller
 * must free.
 *
 * Examples:
 *   encode("test")              returns "TGST"
 *   encode("This is a message") returns "tHKS KS C MGSSCGG"
 */
char *encode(const char *message)
{
    size_t len = strlen(message);
    char *result = malloc(len + 1);
    if (result == NULL) {
        return NULL;
    }
    for (size_t i = 0; i < len; i++) {
        result[i] = encode_char(message[i]);
    }
    result[len] = '\0';
    return result;
}
