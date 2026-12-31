public class Solution {

    /**
     * Finds the minimum path of length {@code k} in a square grid.
     *
     * <p>The grid has N rows and N columns (N &gt;= 2), and each cell contains a value. Every
     * integer in the range [1, N * N] inclusive appears exactly once on the cells of the grid.
     *
     * <p>You can start from any cell, and in each step you can move to any of the neighbor cells,
     * in other words, you can go to cells which share an edge with your current cell. Please note
     * that a path of length k means visiting exactly k cells (not necessarily distinct). You
     * CANNOT go off the grid.
     *
     * <p>A path A (of length k) is considered less than a path B (of length k) if, after making
     * the ordered lists of the values on the cells that A and B go through (let's call them lstA
     * and lstB), lstA is lexicographically less than lstB. In other words, there exists an integer
     * index i (1 &lt;= i &lt;= k) such that lstA[i] &lt; lstB[i] and for any j (1 &lt;= j &lt; i)
     * we have lstA[j] = lstB[j]. It is guaranteed that the answer is unique.
     *
     * <p>Examples:
     *
     * <pre>{@code
     * minPath(new long[][] {{1, 2, 3}, {4, 5, 6}, {7, 8, 9}}, 3) // returns {1, 2, 1}
     * minPath(new long[][] {{5, 9, 3}, {4, 1, 6}, {7, 8, 2}}, 1) // returns {1}
     * }</pre>
     *
     * @param grid the N x N grid of distinct values from 1 to N * N
     * @param k the number of cells to visit, a positive integer
     * @return the ordered values on the cells that the minimum path goes through
     */
    public static long[] minPath(long[][] grid, long k) {
        // The best path starts at 1 and alternates between 1 and its smallest neighbor.
        long smallest = smallestNeighborOfOne(grid);
        long[] path = new long[Math.toIntExact(k)];
        for (int i = 0; i < path.length; i++) {
            path[i] = i % 2 == 0 ? 1 : smallest;
        }
        return path;
    }

    private static long smallestNeighborOfOne(long[][] grid) {
        int[][] directions = {{-1, 0}, {1, 0}, {0, -1}, {0, 1}};
        long smallest = Long.MAX_VALUE;
        for (int row = 0; row < grid.length; row++) {
            for (int col = 0; col < grid[row].length; col++) {
                if (grid[row][col] != 1) {
                    continue;
                }
                for (int[] d : directions) {
                    int r = row + d[0];
                    int c = col + d[1];
                    if (r >= 0 && r < grid.length && c >= 0 && c < grid[r].length) {
                        smallest = Math.min(smallest, grid[r][c]);
                    }
                }
            }
        }
        return smallest;
    }
}
