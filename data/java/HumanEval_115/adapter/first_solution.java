public class Solution {

    /**
     * You are given a rectangular grid of wells. Each row represents a single well,
     * and each 1 in a row represents a single unit of water.
     * Each well has a corresponding bucket that can be used to extract water from it,
     * and all buckets have the same capacity.
     * Your task is to use the buckets to empty the wells.
     *
     * <p>Example 1:
     * <pre>{@code
     * long[][] grid = {{0, 0, 1, 0}, {0, 1, 0, 0}, {1, 1, 1, 1}};
     * maxFill(grid, 1) // returns 6
     * }</pre>
     *
     * <p>Example 2:
     * <pre>{@code
     * long[][] grid = {{0, 0, 1, 1}, {0, 0, 0, 0}, {1, 1, 1, 1}, {0, 1, 1, 1}};
     * maxFill(grid, 2) // returns 5
     * }</pre>
     *
     * <p>Example 3:
     * <pre>{@code
     * long[][] grid = {{0, 0, 0}, {0, 0, 0}};
     * maxFill(grid, 5) // returns 0
     * }</pre>
     *
     * <p>Constraints:
     * <ul>
     *   <li>all wells have the same length</li>
     *   <li>{@code 1 <= grid.length <= 100}</li>
     *   <li>{@code 1 <= grid[i].length <= 100}</li>
     *   <li>{@code grid[i][j]} is 0 or 1</li>
     *   <li>{@code 1 <= capacity <= 10}</li>
     * </ul>
     *
     * @param grid the wells, one per row
     * @param capacity the capacity of each bucket
     * @return the number of times you need to lower the buckets
     */
    public static long maxFill(long[][] grid, long capacity) {
        long total = 0;
        for (long[] well : grid) {
            long water = 0;
            for (long unit : well) {
                water += unit;
            }
            total += (water + capacity - 1) / capacity;
        }
        return total;
    }
}
