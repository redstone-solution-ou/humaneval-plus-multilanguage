/**
 * Returns a new array that is identical to `numbers` at the indices that are
 * not divisible by three, while its values at the indices that are divisible
 * by three are the values of `numbers` at those same indices, sorted in
 * ascending numeric order.
 *
 * @example
 * sortThird([1, 2, 3]); // [1, 2, 3]
 *
 * @example
 * sortThird([5, 6, 3, 4, 8, 9, 2]); // [2, 6, 3, 4, 8, 9, 5]
 *
 * @param {number[]} numbers
 * @returns {number[]}
 */
export function sortThird(numbers) {
  const thirds = numbers
    .filter((_, i) => i % 3 === 0)
    .sort((a, b) => a - b);
  return numbers.map((x, i) => (i % 3 === 0 ? thirds[i / 3] : x));
}
