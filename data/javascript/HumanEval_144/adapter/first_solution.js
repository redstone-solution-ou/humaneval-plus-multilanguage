/**
 * Simplifies the expression x * n, and reports whether it evaluates to a
 * whole number.
 *
 * Both x and n are string representations of a fraction, in the format
 * "<numerator>/<denominator>", where both the numerator and the denominator
 * are positive whole numbers.
 *
 * You can assume that x and n are valid fractions, and that they do not have
 * zero as denominator.
 *
 * @example
 * simplify("1/5", "5/1"); // true
 * simplify("1/6", "2/1"); // false
 * simplify("7/10", "10/2"); // false
 *
 * @param {string} x - The first fraction.
 * @param {string} n - The second fraction.
 * @returns {boolean} true if x * n is a whole number, false otherwise.
 */
export function simplify(x, n) {
  // BigInt keeps the products exact when they exceed 2^53.
  const [xNumerator, xDenominator] = x.split("/").map((part) => BigInt(part));
  const [nNumerator, nDenominator] = n.split("/").map((part) => BigInt(part));
  return (xNumerator * nNumerator) % (xDenominator * nDenominator) === 0n;
}
