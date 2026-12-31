/**
 * Computes the derivative of a polynomial.
 *
 * `xs` holds the coefficients of the polynomial, lowest degree first:
 * xs[0] + xs[1] * x + xs[2] * x^2 + ...
 *
 * Returns the coefficients of the derivative in the same form.
 *
 * @param {number[]} xs - The coefficients of the polynomial.
 * @returns {number[]} The coefficients of its derivative.
 *
 * @example
 * derivative([3, 1, 2, 4, 5]); // [1, 4, 12, 20]
 *
 * @example
 * derivative([1, 2, 3]); // [2, 6]
 */
export function derivative(xs) {
  return xs.slice(1).map((coefficient, i) => coefficient * (i + 1));
}
