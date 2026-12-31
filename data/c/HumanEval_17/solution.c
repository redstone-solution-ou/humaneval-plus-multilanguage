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
    *out_len = 0;

    /* Each note takes at least one character. */
    int64_t *beats = malloc((strlen(music_string) + 1) * sizeof *beats);
    if (beats == NULL) {
        return NULL;
    }

    size_t count = 0;
    const char *p = music_string;
    while (*p != '\0') {
        if (p[0] == 'o' && p[1] == '|') {
            beats[count++] = 2;
            p += 2;
        } else if (p[0] == 'o') {
            beats[count++] = 4;
            p += 1;
        } else if (p[0] == '.' && p[1] == '|') {
            beats[count++] = 1;
            p += 2;
        } else {
            p += 1;
        }
    }

    *out_len = count;
    return beats;
}
