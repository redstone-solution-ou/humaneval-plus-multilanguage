/**
 * From a given array of integers, generate an array of the rolling maximum
 * element found up to each position in the sequence.
 *
 * @example
 * rollingMax([1, 2, 3, 2, 3, 4, 2]); // [1, 2, 3, 3, 3, 4, 4]
 *
 * @param {number[]} numbers
 * @returns {number[]}
 */
export function rollingMax(numbers) {
  let max = -Infinity;
  return numbers.map((n) => {
    if (n > max) {
      max = n;
    }
    return max;
  });
}
