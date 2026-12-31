/** Parses a `<numerator>/<denominator>` string into its two parts. */
function parseFraction(text: string): [bigint, bigint] {
  const slash = text.indexOf("/");
  return [BigInt(text.slice(0, slash)), BigInt(text.slice(slash + 1))];
}

/**
 * Simplifies the expression `x * n` and reports whether it is a whole number.
 *
 * Both `x` and `n` are string representations of a fraction, in the format
 * `<numerator>/<denominator>`, where both the numerator and the denominator
 * are positive whole numbers.
 *
 * You can assume that `x` and `n` are valid fractions, and do not have zero
 * as denominator.
 *
 * @param x - The first fraction.
 * @param n - The second fraction.
 * @returns `true` if `x * n` evaluates to a whole number, and `false` otherwise.
 *
 * @example
 * simplify("1/5", "5/1"); // true
 * simplify("1/6", "2/1"); // false
 * simplify("7/10", "10/2"); // false
 */
export function simplify(x: string, n: string): boolean {
  // BigInt keeps the products exact, even above 2^53.
  const [xNumerator, xDenominator] = parseFraction(x);
  const [nNumerator, nDenominator] = parseFraction(n);
  return (xNumerator * nNumerator) % (xDenominator * nDenominator) === BigInt(0);
}
