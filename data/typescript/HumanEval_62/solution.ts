/**
 * Computes the derivative of a polynomial.
 *
 * `xs` holds the coefficients of the polynomial
 * `xs[0] + xs[1] * x + xs[2] * x^2 + ...`.
 *
 * @param xs - The coefficients, from the constant term upwards.
 * @returns The coefficients of the derivative, in the same form.
 *
 * @example
 * derivative([3, 1, 2, 4, 5]); // [1, 4, 12, 20]
 *
 * @example
 * derivative([1, 2, 3]); // [2, 6]
 */
export function derivative(xs: number[]): number[] {
  return xs.slice(1).map((coefficient, i) => coefficient * (i + 1));
}
