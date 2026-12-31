function digitSum(n) {
  const digits = Array.from(String(Math.abs(n)), Number);
  if (n < 0) {
    digits[0] = -digits[0];
  }
  return digits.reduce((sum, digit) => sum + digit, 0);
}

/**
 * Sorts the given array of integers in ascending order according to the sum
 * of their digits, and returns the result as a new array.
 *
 * Note: if several items have the same sum of digits, order them based on
 * their index in the original array.
 *
 * For a negative number, the first digit counts as negative: the digits of
 * -12 are -1 and 2, so their sum is 1.
 *
 * @example
 * orderByPoints([1, 11, -1, -11, -12]); // => [-1, -11, 1, -12, 11]
 * orderByPoints([]); // => []
 *
 * @param {number[]} nums - The integers to sort.
 * @returns {number[]} The integers ordered by the sum of their digits.
 */
export function orderByPoints(nums) {
  // Array.prototype.toSorted is stable, so ties keep their original order.
  return nums.toSorted((a, b) => digitSum(a) - digitSum(b));
}
