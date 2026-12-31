function countOnes(value: number): number {
  let ones = 0;
  for (const digit of Math.abs(value).toString(2)) {
    if (digit === "1") {
      ones++;
    }
  }
  return ones;
}

/**
 * Sorts an array of integers in ascending order of the number of ones in
 * their binary representation. Integers with the same number of ones are
 * sorted by their decimal value, in ascending order.
 *
 * For a negative integer, count the ones in the binary representation of its
 * absolute value (for example, -6 has two ones, because 6 is 110 in binary).
 *
 * Returns a new array and leaves the input unchanged.
 *
 * @example
 * sortArray([1, 5, 2, 3, 4]); // [1, 2, 4, 3, 5]
 * sortArray([-2, -3, -4, -5, -6]); // [-4, -2, -6, -5, -3]
 * sortArray([1, 0, 2, 3, 4]); // [0, 1, 2, 4, 3]
 */
export function sortArray(arr: readonly number[]): number[] {
  return [...arr].sort((a, b) => countOnes(a) - countOnes(b) || a - b);
}
