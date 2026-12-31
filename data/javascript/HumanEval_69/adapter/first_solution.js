/**
 * Given a non-empty array of positive integers, returns the greatest integer
 * that is greater than zero and whose frequency is greater than or equal to
 * the value of the integer itself.
 *
 * The frequency of an integer is the number of times it appears in the array.
 * If no such value exists, returns -1.
 *
 * @example
 * search([4, 1, 2, 2, 3, 1]); // 2
 * search([1, 2, 2, 3, 3, 3, 4, 4, 4]); // 3
 * search([5, 5, 4, 4, 4]); // -1
 *
 * @param {number[]} numbers - a non-empty array of positive integers
 * @returns {number} the greatest such integer, or -1 if there is none
 */
export function search(numbers) {
  const counts = new Map();
  for (const n of numbers) {
    counts.set(n, (counts.get(n) ?? 0) + 1);
  }

  let best = -1;
  for (const [value, count] of counts) {
    if (value > 0 && count >= value && value > best) {
      best = value;
    }
  }
  return best;
}
