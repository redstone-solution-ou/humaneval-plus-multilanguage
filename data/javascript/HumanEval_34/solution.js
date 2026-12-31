/**
 * Returns the sorted unique elements of an array.
 *
 * The array holds either only numbers or only strings. The result is in
 * ascending order: numbers by numeric value, strings by the `<` operator.
 *
 * @example
 * unique([5, 3, 5, 2, 3, 3, 9, 0, 123]);
 * // => [0, 2, 3, 5, 9, 123]
 *
 * @param {number[] | string[]} values
 * @returns {number[] | string[]}
 */
export function unique(values) {
  return [...new Set(values)].sort((a, b) => {
    if (a < b) return -1;
    if (a > b) return 1;
    return 0;
  });
}
