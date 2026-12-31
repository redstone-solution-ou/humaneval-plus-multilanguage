/**
 * Given an array of numbers (of at least two elements), apply a linear transform
 * to that array, such that the smallest number will become 0 and the largest will
 * become 1. Returns a new array.
 *
 * @example
 * rescaleToUnit([1.0, 2.0, 3.0, 4.0, 5.0]); // [0, 0.25, 0.5, 0.75, 1]
 *
 * @param {number[]} numbers
 * @returns {number[]}
 */
export function rescaleToUnit(numbers) {
  const min = Math.min(...numbers);
  const max = Math.max(...numbers);
  const range = max - min;
  return numbers.map((x) => (x - min) / range);
}
