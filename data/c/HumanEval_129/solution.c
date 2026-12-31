#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

/*
 * Given a grid with n rows and n columns (n >= 2) and a positive integer k,
 * each cell of the grid contains a value. Every integer in the range
 * [1, n * n] inclusive appears exactly once on the cells of the grid.
 * grid[r][c] is the value in row r and column c.
 *
 * Find the minimum path of length k in the grid. You can start from any cell,
 * and in each step you can move to any of the neighbor cells, in other words,
 * you can go to cells which share an edge with your current cell.
 * Please note that a path of length k means visiting exactly k cells (not
 * necessarily distinct).
 * You CANNOT go off the grid.
 *
 * A path A (of length k) is considered less than a path B (of length k) if,
 * after making the ordered arrays of the values on the cells that A and B go
 * through (let's call them a and b), a is lexicographically less than b. In
 * other words, there exists an index i (0 <= i < k) such that a[i] < b[i] and
 * for any j (0 <= j < i) we have a[j] == b[j].
 * It is guaranteed that the answer is unique.
 *
 * Return a newly allocated array of the values on the cells that the minimum
 * path goes through, in order, and store its length in *out_len. The array is
 * allocated with malloc, and the caller must free it. The grid is not modified.
 *
 * Examples:
 *
 *   grid = {{1, 2, 3}, {4, 5, 6}, {7, 8, 9}}, n = 3, k = 3
 *   result: {1, 2, 1}, *out_len = 3
 *
 *   grid = {{5, 9, 3}, {4, 1, 6}, {7, 8, 2}}, n = 3, k = 1
 *   result: {1}, *out_len = 1
 */
int64_t *min_path(const int64_t *const *grid, size_t n, int64_t k, size_t *out_len)
{
    *out_len = 0;
    if (k <= 0) {
        return NULL;
    }

    /* The best path starts at 1 and alternates with its smallest neighbor. */
    int64_t neighbor = INT64_MAX;
    for (size_t r = 0; r < n; r++) {
        for (size_t c = 0; c < n; c++) {
            if (grid[r][c] != 1) {
                continue;
            }
            if (r > 0 && grid[r - 1][c] < neighbor) {
                neighbor = grid[r - 1][c];
            }
            if (r + 1 < n && grid[r + 1][c] < neighbor) {
                neighbor = grid[r + 1][c];
            }
            if (c > 0 && grid[r][c - 1] < neighbor) {
                neighbor = grid[r][c - 1];
            }
            if (c + 1 < n && grid[r][c + 1] < neighbor) {
                neighbor = grid[r][c + 1];
            }
        }
    }

    size_t len = (size_t)k;
    int64_t *path = malloc(len * sizeof *path);
    if (path == NULL) {
        return NULL;
    }
    for (size_t i = 0; i < len; i++) {
        path[i] = (i % 2 == 0) ? 1 : neighbor;
    }
    *out_len = len;
    return path;
}
