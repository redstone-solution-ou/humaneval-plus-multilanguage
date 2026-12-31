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
 * Finds a zero of a polynomial: a number `x` such that `poly(xs, x)` is 0
 * (an absolute error of at most 1e-4 on `poly(xs, x)` is accepted).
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
  // Widen the interval until the polynomial changes sign on it.
  let begin = -1;
  let end = 1;
  let atBegin = poly(xs, begin);
  let atEnd = poly(xs, end);
  while (atBegin !== 0 && atEnd !== 0 && Math.sign(atBegin) === Math.sign(atEnd)) {
    begin *= 2;
    end *= 2;
    atBegin = poly(xs, begin);
    atEnd = poly(xs, end);
  }
  if (atBegin === 0) return begin;
  if (atEnd === 0) return end;

  // Bisect down to adjacent doubles, and keep the point closest to a zero.
  const beginSign = Math.sign(atBegin);
  let best = Math.abs(atBegin) < Math.abs(atEnd) ? begin : end;
  let bestError = Math.min(Math.abs(atBegin), Math.abs(atEnd));
  while (true) {
    const center = (begin + end) / 2;
    if (center === begin || center === end) return best;
    const value = poly(xs, center);
    if (value === 0) return center;
    if (Math.abs(value) < bestError) {
      best = center;
      bestError = Math.abs(value);
    }
    if (Math.sign(value) === beginSign) {
      begin = center;
    } else {
      end = center;
    }
  }
}
