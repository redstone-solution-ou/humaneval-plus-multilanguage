/**
 * Sorts an array of integers in ascending order of the number of ones in their
 * binary representation. Integers with the same number of ones are sorted by
 * their numeric value, in ascending order.
 *
 * For a negative integer, count the ones in the binary representation of its
 * absolute value.
 *
 * Returns a new array and leaves the input array unchanged.
 *
 * @example
 * sortArray([1, 5, 2, 3, 4]); // [1, 2, 4, 3, 5]
 * sortArray([-2, -3, -4, -5, -6]); // [-4, -2, -6, -5, -3]
 * sortArray([1, 0, 2, 3, 4]); // [0, 1, 2, 4, 3]
 *
 * @param {number[]} arr - The integers to sort.
 * @returns {number[]} A new, sorted array.
 */
export function sortArray(arr) {
  return [...arr].sort((a, b) => countOnes(a) - countOnes(b) || a - b);
}

function countOnes(n) {
  let count = 0;
  for (const digit of Math.abs(n).toString(2)) {
    if (digit === "1") count++;
  }
  return count;
}
