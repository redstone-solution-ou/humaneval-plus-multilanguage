#include <stddef.h>
#include <stdlib.h>
#include <string.h>

#define PLANET_COUNT 8

static const char *const PLANETS[PLANET_COUNT] = {
    "Mercury", "Venus", "Earth", "Mars",
    "Jupiter", "Saturn", "Uranus", "Neptune",
};

/* Returns the index of the planet, or -1 if the name is not correct. */
static int planet_index(const char *name)
{
    for (int i = 0; i < PLANET_COUNT; i++) {
        if (strcmp(PLANETS[i], name) == 0) {
            return i;
        }
    }
    return -1;
}

/*
 * There are eight planets in our solar system: the closest to the Sun is
 * Mercury, the next one is Venus, then Earth, Mars, Jupiter, Saturn, Uranus,
 * Neptune.
 *
 * Write a function that takes two planet names as strings, planet1 and
 * planet2. The function should return an array containing all planets whose
 * orbits are located strictly between the orbit of planet1 and the orbit of
 * planet2, sorted by the proximity to the Sun, and store the number of planets
 * in *out_len.
 *
 * If planet1 or planet2 is not a correct planet name, the result is empty.
 * When the result is empty, *out_len is set to 0 and the returned pointer may
 * be NULL.
 *
 * The returned array is allocated with malloc and the caller must free it.
 * The strings in it are string literals and must not be freed.
 *
 * Examples:
 *   bf("Jupiter", "Neptune", &len) => {"Saturn", "Uranus"}, len = 2
 *   bf("Earth", "Mercury", &len)   => {"Venus"}, len = 1
 *   bf("Mercury", "Uranus", &len)
 *       => {"Venus", "Earth", "Mars", "Jupiter", "Saturn"}, len = 5
 */
const char **bf(const char *planet1, const char *planet2, size_t *out_len)
{
    *out_len = 0;

    int lo = planet_index(planet1);
    int hi = planet_index(planet2);
    if (lo < 0 || hi < 0) {
        return NULL;
    }
    if (lo > hi) {
        int tmp = lo;
        lo = hi;
        hi = tmp;
    }
    if (hi - lo < 2) {
        return NULL;
    }

    size_t count = (size_t)(hi - lo - 1);
    const char **result = malloc(count * sizeof *result);
    if (result == NULL) {
        return NULL;
    }
    for (size_t i = 0; i < count; i++) {
        result[i] = PLANETS[(size_t)lo + 1 + i];
    }
    *out_len = count;
    return result;
}
