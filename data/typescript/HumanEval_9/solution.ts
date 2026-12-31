/**
 * From a given list of integers, generates the list of the rolling maximum:
 * each element of the result is the largest element found up to and including
 * that position in the sequence.
 *
 * @example
 * rollingMax([1, 2, 3, 2, 3, 4, 2]); // [1, 2, 3, 3, 3, 4, 4]
 */
export function rollingMax(numbers: readonly number[]): number[] {
  let max = -Infinity;
  return numbers.map((n) => {
    if (n > max) {
      max = n;
    }
    return max;
  });
}
