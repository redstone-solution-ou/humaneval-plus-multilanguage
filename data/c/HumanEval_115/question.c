#include <stddef.h>
#include <stdint.h>

/*
 * You are given a rectangular grid of wells. Each row represents a single
 * well, and each 1 in a row represents a single unit of water.
 * Each well has a corresponding bucket that can be used to extract water
 * from it, and all buckets have the same capacity.
 * Your task is to use the buckets to empty the wells.
 * Return the number of times you need to lower the buckets.
 *
 * Parameters:
 *   grid      array of `rows` pointers, each to a row of `cols` values
 *   rows      number of wells (rows of the grid)
 *   cols      length of each well
 *   capacity  capacity of each bucket
 *
 * The grid is read-only and stays owned by the caller.
 *
 * Example 1:
 *     Input:
 *         grid: {{0,0,1,0}, {0,1,0,0}, {1,1,1,1}}, rows: 3, cols: 4
 *         capacity: 1
 *     Output: 6
 *
 * Example 2:
 *     Input:
 *         grid: {{0,0,1,1}, {0,0,0,0}, {1,1,1,1}, {0,1,1,1}}, rows: 4, cols: 4
 *         capacity: 2
 *     Output: 5
 *
 * Example 3:
 *     Input:
 *         grid: {{0,0,0}, {0,0,0}}, rows: 2, cols: 3
 *         capacity: 5
 *     Output: 0
 *
 * Constraints:
 *     - all wells have the same length
 *     - 1 <= rows <= 100
 *     - 1 <= cols <= 100
 *     - grid[i][j] is 0 or 1
 *     - 1 <= capacity <= 10
 */
int64_t max_fill(const int64_t *const *grid, size_t rows, size_t cols, int64_t capacity)
{
    (void)grid;
    (void)rows;
    (void)cols;
    (void)capacity;
    return 0;
}
