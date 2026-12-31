const abs = (value) => (value < 0n ? -value : value);

/**
 * Returns true if the number `x` is a simple power of `n`, and false in other
 * cases.
 *
 * `x` is a simple power of `n` if `n ** k === x` for some integer `k >= 0`.
 * Both numbers can be zero or negative, and they can be arbitrarily large.
 *
 * @example
 * isSimplePower(1n, 4n); // => true
 * isSimplePower(2n, 2n); // => true
 * isSimplePower(8n, 2n); // => true
 * isSimplePower(3n, 2n); // => false
 * isSimplePower(3n, 1n); // => false
 * isSimplePower(5n, 3n); // => false
 *
 * @param {bigint} x - The number to check.
 * @param {bigint} n - The base of the power.
 * @returns {boolean} Whether `x` is a simple power of `n`.
 */
export function isSimplePower(x, n) {
  // n ** 0n is 1n for every n.
  if (x === 1n) return true;
  // The powers of 0, 1 and -1 do not grow: they are only 1n and n itself.
  if (abs(n) <= 1n) return x === n;

  const limit = abs(x);
  let power = n;
  while (abs(power) < limit) {
    power *= n;
  }
  // For a negative n, the sign of the power must match too.
  return power === x;
}
