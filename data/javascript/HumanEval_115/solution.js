/**
 * You are given a rectangular grid of wells. Each row represents a single well,
 * and each 1 in a row represents a single unit of water.
 * Each well has a corresponding bucket that can be used to extract water from it,
 * and all buckets have the same capacity.
 * Your task is to use the buckets to empty the wells.
 * Return the number of times you need to lower the buckets.
 *
 * Constraints:
 *   - all wells have the same length
 *   - 1 <= grid.length <= 10^2
 *   - 1 <= grid[i].length <= 10^2
 *   - grid[i][j] is 0 or 1
 *   - 1 <= capacity <= 10
 *
 * @example
 * maxFill([[0, 0, 1, 0], [0, 1, 0, 0], [1, 1, 1, 1]], 1); // => 6
 *
 * @example
 * maxFill([[0, 0, 1, 1], [0, 0, 0, 0], [1, 1, 1, 1], [0, 1, 1, 1]], 2); // => 5
 *
 * @example
 * maxFill([[0, 0, 0], [0, 0, 0]], 5); // => 0
 *
 * @param {number[][]} grid - the wells, one per row
 * @param {number} capacity - the capacity of each bucket
 * @returns {number} the number of times the buckets are lowered
 */
export function maxFill(grid, capacity) {
  let total = 0;
  for (const well of grid) {
    const water = well.reduce((sum, unit) => sum + unit, 0);
    total += Math.ceil(water / capacity);
  }
  return total;
}
