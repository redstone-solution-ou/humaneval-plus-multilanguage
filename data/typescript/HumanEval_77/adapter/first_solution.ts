/**
 * Checks whether an integer is the cube of some integer.
 *
 * The input is always a valid integer, and it can be negative or
 * arbitrarily large.
 *
 * @param a - The integer to check.
 * @returns `true` if `a` is the cube of an integer, `false` otherwise.
 *
 * @example
 * isCube(1n); // true
 * isCube(2n); // false
 * isCube(-1n); // true
 * isCube(64n); // true
 * isCube(0n); // true
 * isCube(180n); // false
 */
export function isCube(a: bigint): boolean {
  const n = a < 0n ? -a : a;

  // Find an upper bound of the cube root.
  let high = 1n;
  while (high * high * high < n) {
    high *= 2n;
  }

  // Binary search for the smallest integer whose cube is at least n.
  let low = 0n;
  while (low < high) {
    const mid = (low + high) / 2n;
    if (mid * mid * mid < n) {
      low = mid + 1n;
    } else {
      high = mid;
    }
  }

  return low * low * low === n;
}
