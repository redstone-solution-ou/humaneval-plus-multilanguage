/**
 * Determines whether the object `q` will fly.
 *
 * The object `q` will fly if it is balanced (it is a palindromic array) and the
 * sum of its elements is less than or equal to the maximum possible weight `w`.
 *
 * @param {number[]} q - The elements of the object.
 * @param {number} w - The maximum possible weight.
 * @returns {boolean} `true` if the object will fly, and `false` otherwise.
 *
 * @example
 * willItFly([1, 2], 5); // => false
 * // 1+2 is less than the maximum possible weight, but it's unbalanced.
 *
 * @example
 * willItFly([3, 2, 3], 1); // => false
 * // It's balanced, but 3+2+3 is more than the maximum possible weight.
 *
 * @example
 * willItFly([3, 2, 3], 9); // => true
 * // 3+2+3 is less than the maximum possible weight, and it's balanced.
 *
 * @example
 * willItFly([3], 5); // => true
 * // 3 is less than the maximum possible weight, and it's balanced.
 */
export function willItFly(q, w) {
  const sum = q.reduce((total, x) => total + x, 0);
  if (sum > w) {
    return false;
  }
  for (let i = 0, j = q.length - 1; i < j; i++, j--) {
    if (q[i] !== q[j]) {
      return false;
    }
  }
  return true;
}
