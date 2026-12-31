#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

/* A coordinate in the data: row and column, both starting with 0. */
typedef struct {
    int64_t row;
    int64_t col;
} coord_t;

/*
 * You are given 2 dimensional data as an array of rows, which is similar to
 * a matrix; however, unlike in a matrix, each row may contain a different
 * number of columns.
 *
 * lst holds n_rows pointers to rows, and row i holds row_lens[i] integers.
 * The pointer of an empty row must not be dereferenced.
 *
 * Given lst and an integer x, find all the integers equal to x in the data,
 * and return an array of their coordinates {row, col}, starting with 0.
 * Sort the coordinates by row in ascending order, and sort the coordinates
 * of the same row by column in descending order.
 *
 * The result is allocated with malloc, and the caller frees it. Its length is
 * stored in *out_len. If x is not found, *out_len is set to 0 and the result
 * may be NULL. The input must not be modified or freed.
 *
 * Examples:
 *   lst = {{1, 2, 3, 4, 5, 6},
 *          {1, 2, 3, 4, 1, 6},
 *          {1, 2, 3, 4, 5, 1}}, row_lens = {6, 6, 6}, n_rows = 3, x = 1
 *     => {{0, 0}, {1, 4}, {1, 0}, {2, 5}, {2, 0}}, *out_len = 5
 *   lst = {}, row_lens = {}, n_rows = 0, x = 1
 *     => {}, *out_len = 0
 *   lst = {{}, {1}, {1, 2, 3}}, row_lens = {0, 1, 3}, n_rows = 3, x = 3
 *     => {{2, 2}}, *out_len = 1
 */
coord_t *get_row(const int64_t *const *lst, const size_t *row_lens, size_t n_rows, int64_t x, size_t *out_len)
{
    (void)lst;
    (void)row_lens;
    (void)n_rows;
    (void)x;
    (void)out_len;
    return NULL;
}
