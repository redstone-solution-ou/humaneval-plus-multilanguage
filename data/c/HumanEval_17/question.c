#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

/**
 * Parse a string of musical notes in a special ASCII format and return an
 * array with the number of beats that each note lasts.
 *
 * Here is a legend:
 *   "o"  - whole note, lasts four beats
 *   "o|" - half note, lasts two beats
 *   ".|" - quarter note, lasts one beat
 *
 * The notes are separated by spaces.
 *
 * @param music_string  NUL-terminated string of notes; it is not modified.
 * @param out_len       Receives the number of notes in the returned array.
 * @return An array of *out_len beat counts, allocated with malloc. The caller
 *         must release it with free(). If there are no notes, *out_len is 0
 *         and the returned pointer may be NULL.
 *
 * Example:
 *   size_t len;
 *   int64_t *beats = parse_music("o o| .| o| o| .| .| .| .| o o", &len);
 *   // len == 11, beats is {4, 2, 1, 2, 2, 1, 1, 1, 1, 4, 4}
 *   free(beats);
 */
int64_t *parse_music(const char *music_string, size_t *out_len)
{
    (void)music_string;
    *out_len = 0;
    return NULL;
}
