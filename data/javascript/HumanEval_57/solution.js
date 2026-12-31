/**
 * Returns true if the array elements are monotonically increasing or decreasing
 * (equal neighbors are allowed).
 *
 * @param {number[]} numbers
 * @returns {boolean}
 *
 * @example
 * monotonic([1, 2, 4, 20]); // true
 *
 * @example
 * monotonic([1, 20, 4, 10]); // false
 *
 * @example
 * monotonic([4, 1, 0, -10]); // true
 */
export function monotonic(numbers) {
  let increasing = true;
  let decreasing = true;
  for (let i = 1; i < numbers.length; i++) {
    if (numbers[i] < numbers[i - 1]) increasing = false;
    if (numbers[i] > numbers[i - 1]) decreasing = false;
  }
  return increasing || decreasing;
}
