/**
 * Evaluates the polynomial with coefficients `xs` at the point `x`.
 *
 * Returns xs[0] + xs[1] * x + xs[2] * x^2 + ... + xs[n] * x^n.
 *
 * @param {number[]} xs
 * @param {number} x
 * @returns {number}
 */
function poly(xs, x) {
  return xs.reduce((sum, coeff, i) => sum + coeff * Math.pow(x, i), 0);
}

/**
 * Finds a zero of a polynomial: a number `x` such that `poly(xs, x)` is 0.
 *
 * `xs` holds the coefficients of the polynomial, from the constant term to the
 * term of the highest degree. Only one zero is returned, even if there are many.
 * `xs` always has an even number of coefficients, and its last coefficient (the
 * one of the highest degree) is not zero, which guarantees that a zero exists.
 *
 * @example
 * // f(x) = 1 + 2x
 * findZero([1, 2]).toFixed(2); // "-0.50"
 *
 * @example
 * // (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3
 * findZero([-6, 11, -6, 1]).toFixed(2); // "1.00"
 *
 * @param {number[]} xs
 * @returns {number}
 */
export function findZero(xs) {
  throw new Error("not implemented");
}
