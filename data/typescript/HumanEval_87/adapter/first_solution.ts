/**
 * You are given 2-dimensional data as nested arrays. It is similar to a
 * matrix, but unlike a matrix, each row may contain a different number of
 * columns.
 *
 * Given `lst` and an integer `x`, find the integers equal to `x` in `lst` and
 * return an array of tuples, `[[row1, column1], [row2, column2], ...]`, such
 * that each tuple is a coordinate `[row, column]`, starting with 0.
 *
 * Sort the coordinates by row in ascending order, and sort the coordinates of
 * the same row by column in descending order.
 *
 * @example
 * getRow([
 *   [1, 2, 3, 4, 5, 6],
 *   [1, 2, 3, 4, 1, 6],
 *   [1, 2, 3, 4, 5, 1],
 * ], 1); // [[0, 0], [1, 4], [1, 0], [2, 5], [2, 0]]
 *
 * @example
 * getRow([], 1); // []
 *
 * @example
 * getRow([[], [1], [1, 2, 3]], 3); // [[2, 2]]
 */
export function getRow(lst: number[][], x: number): [number, number][] {
  const result: [number, number][] = [];
  lst.forEach((row, i) => {
    for (let j = row.length - 1; j >= 0; j--) {
      if (row[j] === x) {
        result.push([i, j]);
      }
    }
  });
  return result;
}
