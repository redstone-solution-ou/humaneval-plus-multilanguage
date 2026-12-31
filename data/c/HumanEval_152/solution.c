#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

/**
 * I think we all remember that feeling when the result of some long-awaited
 * event is finally known. The feelings and thoughts you have at that moment are
 * definitely worth noting down and comparing.
 *
 * Your task is to determine if a person correctly guessed the results of a
 * number of matches. You are given two arrays, game (the scores) and guess (the
 * guesses), each of length n, where each index shows a match.
 *
 * Return an array of the same length denoting how far off each guess was. If
 * they have guessed correctly, the value is 0, and if not, the value is the
 * absolute difference between the guess and the score.
 *
 * The result is allocated with malloc, and its length is stored in *result_len.
 * The caller must free it. It may be NULL when n is 0. The input arrays are not
 * modified.
 *
 * Examples:
 *
 *   size_t len;
 *   compare((int64_t[]){1, 2, 3, 4, 5, 1}, (int64_t[]){1, 2, 3, 4, 2, -2}, 6, &len)
 *     returns {0, 0, 0, 0, 3, 3} and sets len to 6
 *   compare((int64_t[]){0, 5, 0, 0, 0, 4}, (int64_t[]){4, 1, 1, 0, 0, -2}, 6, &len)
 *     returns {4, 4, 1, 0, 0, 6} and sets len to 6
 */
int64_t *compare(const int64_t *game, const int64_t *guess, size_t n, size_t *result_len)
{
    *result_len = 0;
    if (n == 0) {
        return NULL;
    }

    int64_t *result = malloc(n * sizeof *result);
    if (result == NULL) {
        return NULL;
    }

    for (size_t i = 0; i < n; i++) {
        result[i] = game[i] > guess[i] ? game[i] - guess[i] : guess[i] - game[i];
    }
    *result_len = n;
    return result;
}
