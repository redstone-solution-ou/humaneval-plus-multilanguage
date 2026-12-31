/**
 * Returns the number of elements in the array that are greater than 10 and
 * whose first and last digits are both odd (1, 3, 5, 7, 9).
 *
 * @param {number[]} nums - An array of integers.
 * @returns {number} The number of elements that meet both conditions.
 *
 * @example
 * specialFilter([15, -73, 14, -15]); // => 1
 *
 * @example
 * specialFilter([33, -2, -3, 45, 21, 109]); // => 2
 */
export function specialFilter(nums) {
  return nums.filter((num) => {
    if (num <= 10) {
      return false;
    }
    let first = num;
    while (first >= 10) {
      first = Math.floor(first / 10);
    }
    return first % 2 === 1 && num % 2 === 1;
  }).length;
}
