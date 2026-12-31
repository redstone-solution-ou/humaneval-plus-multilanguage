/**
 * Given a grid with N rows and N columns (N >= 2) and a positive integer k,
 * each cell of the grid contains a value. Every integer in the range
 * [1, N * N] inclusive appears exactly once on the cells of the grid.
 *
 * Find the minimum path of length k in the grid. You can start from any cell,
 * and in each step you can move to any of the neighbor cells, in other words,
 * you can go to cells which share an edge with your current cell.
 * Please note that a path of length k means visiting exactly k cells (not
 * necessarily distinct).
 * You CANNOT go off the grid.
 *
 * A path A (of length k) is considered less than a path B (of length k) if,
 * after making the ordered lists of the values on the cells that A and B go
 * through (let's call them lstA and lstB), lstA is lexicographically less than
 * lstB. In other words, there exists an integer index i (1 <= i <= k) such that
 * lstA[i] < lstB[i] and for any j (1 <= j < i) we have lstA[j] = lstB[j].
 * It is guaranteed that the answer is unique.
 *
 * Return an ordered array of the values on the cells that the minimum path
 * goes through.
 *
 * @example
 * minPath([[1, 2, 3], [4, 5, 6], [7, 8, 9]], 3); // => [1, 2, 1]
 *
 * @example
 * minPath([[5, 9, 3], [4, 1, 6], [7, 8, 2]], 1); // => [1]
 *
 * @param {number[][]} grid - An N x N grid of the integers 1 to N * N.
 * @param {number} k - The length of the path (a positive integer).
 * @returns {number[]} The values along the minimum path.
 */
export function minPath(grid, k) {
  // The minimum path starts at 1 and alternates with its smallest neighbor.
  const row = grid.findIndex((cells) => cells.includes(1));
  const col = grid[row].indexOf(1);
  const smallestNeighbor = Math.min(
    grid[row - 1]?.[col] ?? Infinity,
    grid[row + 1]?.[col] ?? Infinity,
    grid[row][col - 1] ?? Infinity,
    grid[row][col + 1] ?? Infinity,
  );
  return Array.from({ length: k }, (_, i) => (i % 2 === 0 ? 1 : smallestNeighbor));
}
