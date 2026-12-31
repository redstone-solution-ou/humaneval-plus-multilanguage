/**
 * You are given 2-dimensional data as nested arrays. It is similar to a
 * matrix, but unlike in a matrix, each row may contain a different number
 * of columns.
 *
 * Given `lst` and an integer `x`, find all the occurrences of `x` in `lst`,
 * and return an array of coordinates, [[row1, column1], [row2, column2], ...],
 * where each coordinate is a [row, column] pair, with indices starting at 0.
 *
 * Sort the coordinates by row in ascending order, and sort the coordinates
 * of the same row by column in descending order.
 *
 * @example
 * getRow([
 *   [1, 2, 3, 4, 5, 6],
 *   [1, 2, 3, 4, 1, 6],
 *   [1, 2, 3, 4, 5, 1],
 * ], 1); // [[0, 0], [1, 4], [1, 0], [2, 5], [2, 0]]
 * getRow([], 1); // []
 * getRow([[], [1], [1, 2, 3]], 3); // [[2, 2]]
 *
 * @param {number[][]} lst - The rows, which may differ in length.
 * @param {number} x - The integer to find.
 * @returns {Array<[number, number]>} The sorted [row, column] pairs.
 */
export function getRow(lst, x) {
  const coordinates = [];
  for (const [row, values] of lst.entries()) {
    for (let column = values.length - 1; column >= 0; column--) {
      if (values[column] === x) {
        coordinates.push([row, column]);
      }
    }
  }
  return coordinates;
}
