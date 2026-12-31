/**
 * Returns a new array that is identical to `numbers` at the odd indices, while
 * its values at the even indices are the values of `numbers` at the even
 * indices, sorted in ascending order. Indices start at 0.
 *
 * @example
 * sortEven([1, 2, 3]); // [1, 2, 3]
 * sortEven([5, 6, 3, 4]); // [3, 6, 5, 4]
 *
 * @param {number[]} numbers
 * @returns {number[]}
 */
export function sortEven(numbers) {
  const evens = numbers
    .filter((_, i) => i % 2 === 0)
    .sort((a, b) => a - b);
  return numbers.map((value, i) => (i % 2 === 0 ? evens[i / 2] : value));
}
