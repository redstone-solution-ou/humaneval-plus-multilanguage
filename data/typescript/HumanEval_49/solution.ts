/**
 * Returns 2^n modulo p (be aware of numerics).
 *
 * @param n - The exponent, a non-negative integer.
 * @param p - The modulus, a positive integer.
 * @returns The remainder of 2^n divided by p.
 *
 * @example
 * modp(3, 5); // 3
 * modp(1101, 101); // 2
 * modp(0, 101); // 1
 * modp(3, 11); // 8
 * modp(100, 101); // 1
 */
export function modp(n: number, p: number): number {
  // BigInt keeps the intermediate products exact for every safe integer p.
  const modulus = BigInt(p);
  let result = 1n % modulus;
  let base = 2n % modulus;
  let exponent = BigInt(n);
  while (exponent > 0n) {
    if (exponent % 2n === 1n) {
      result = (result * base) % modulus;
    }
    base = (base * base) % modulus;
    exponent /= 2n;
  }
  return Number(result);
}
