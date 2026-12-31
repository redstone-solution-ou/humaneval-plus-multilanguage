function abs(value: bigint): bigint {
  return value < 0n ? -value : value;
}

/**
 * Returns `true` if the number `x` is a simple power of `n`, and `false` otherwise.
 *
 * `x` is a simple power of `n` if `n ** k === x` for some non-negative integer `k`.
 * Both `x` and `n` can be zero or negative, and `n ** 0n` is `1n` for every `n`.
 *
 * @example
 * isSimplePower(1n, 4n); // => true
 * isSimplePower(2n, 2n); // => true
 * isSimplePower(8n, 2n); // => true
 * isSimplePower(3n, 2n); // => false
 * isSimplePower(3n, 1n); // => false
 * isSimplePower(5n, 3n); // => false
 */
export function isSimplePower(x: bigint, n: bigint): boolean {
  if (x === 1n) {
    return true;
  }
  // The powers of 0, 1 and -1 do not grow, so only n itself remains to check.
  if (abs(n) <= 1n) {
    return x === n;
  }
  const limit = abs(x);
  let power = n;
  while (abs(power) < limit) {
    power *= n;
  }
  return power === x;
}
