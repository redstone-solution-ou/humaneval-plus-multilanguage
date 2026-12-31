/**
 * Returns 2^n modulo p (be aware of numerics).
 *
 * @param {number} n - The exponent, a non-negative integer.
 * @param {number} p - The modulus, a positive integer.
 * @returns {number} The remainder of 2^n divided by p.
 *
 * @example
 * modp(3, 5); // 3
 * modp(1101, 101); // 2
 * modp(0, 101); // 1
 * modp(3, 11); // 8
 * modp(100, 101); // 1
 */
export function modp(n, p) {
  // BigInt keeps the intermediate products exact for every safe integer p.
  const modulus = BigInt(p);
  let exponent = BigInt(n);
  let base = 2n % modulus;
  let result = 1n % modulus;
  while (exponent > 0n) {
    if (exponent & 1n) {
      result = (result * base) % modulus;
    }
    base = (base * base) % modulus;
    exponent >>= 1n;
  }
  return Number(result);
}
