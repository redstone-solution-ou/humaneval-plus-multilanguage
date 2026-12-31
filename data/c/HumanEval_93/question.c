#include <stdlib.h>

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
    (void)message;
    return NULL;
}
