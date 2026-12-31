/**
 * Returns `true` if the object `q` will fly, and `false` otherwise.
 *
 * The object `q` will fly if it is balanced (it is a palindromic array) and the
 * sum of its elements is less than or equal to the maximum possible weight `w`.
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
export function willItFly(q: readonly number[], w: number): boolean {
  const total = q.reduce((sum, x) => sum + x, 0);
  if (total > w) {
    return false;
  }
  return q.every((x, i) => x === q[q.length - 1 - i]);
}
