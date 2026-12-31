/**
 * Insert the number `delimiter` between every two consecutive elements of the
 * input array `numbers`, and return the result as a new array.
 *
 * @example
 * intersperse([], 4); // []
 *
 * @example
 * intersperse([1, 2, 3], 4); // [1, 4, 2, 4, 3]
 *
 * @param {number[]} numbers - An array of integers.
 * @param {number} delimiter - The integer to insert between the elements.
 * @returns {number[]} A new array with the delimiter between the elements.
 */
export function intersperse(numbers, delimiter) {
  return numbers.flatMap((n, i) => (i === 0 ? [n] : [delimiter, n]));
}
