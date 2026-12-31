/**
 * Returns the floor of the cube root of a non-negative BigInt.
 *
 * @param {bigint} n
 * @returns {bigint}
 */
function integerCubeRoot(n) {
  if (n < 2n) {
    return n;
  }
  // Newton's method, from a power of two that is above the cube root.
  const bits = n.toString(2).length;
  let x = 1n << BigInt(Math.ceil(bits / 3));
  while (true) {
    const next = (2n * x + n / (x * x)) / 3n;
    if (next >= x) {
      return x;
    }
    x = next;
  }
}

/**
 * Returns whether the integer `a` is the cube of some integer.
 *
 * The input is a BigInt, may be negative, and is always valid.
 *
 * @param {bigint} a - The integer to test.
 * @returns {boolean} `true` if `a` is a perfect cube, `false` otherwise.
 *
 * @example
 * isCube(1n);   // true
 * isCube(2n);   // false
 * isCube(-1n);  // true
 * isCube(64n);  // true
 * isCube(0n);   // true
 * isCube(180n); // false
 */
export function isCube(a) {
  const magnitude = a < 0n ? -a : a;
  const root = integerCubeRoot(magnitude);
  return root * root * root === magnitude;
}
