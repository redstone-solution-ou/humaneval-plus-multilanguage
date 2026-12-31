#include <stddef.h>
#include <stdlib.h>
#include <string.h>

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
    (void)planet1;
    (void)planet2;
    *out_len = 0;
    return NULL;
}
