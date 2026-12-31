/**
 * Evaluates the polynomial with coefficients `xs` at the point `x`.
 *
 * Returns `xs[0] + xs[1] * x + xs[2] * x^2 + ... + xs[n] * x^n`.
 */
export function poly(xs: number[], x: number): number {
  return xs.reduce((sum, coeff, i) => sum + coeff * Math.pow(x, i), 0);
}

/**
 * Finds a zero of a polynomial, i.e. a number `x` such that `poly(xs, x)` is 0
 * (up to a small numerical error).
 *
 * Only one zero is returned, even if there are many.
 * The array `xs` always has an even number of coefficients, and its last
 * coefficient (the one of the highest power) is non-zero, which guarantees
 * that a solution exists.
 *
 * @param xs - The coefficients of the polynomial, from the constant term up.
 * @returns A zero of the polynomial.
 *
 * @example
 * // f(x) = 1 + 2x
 * findZero([1, 2]).toFixed(2); // "-0.50"
 *
 * @example
 * // (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3
 * findZero([-6, 11, -6, 1]).toFixed(2); // "1.00"
 */
export function findZero(xs: number[]): number {
  // Widen the interval until the polynomial changes sign on it.
  let begin = -1;
  let end = 1;
  while (Math.sign(poly(xs, begin)) * Math.sign(poly(xs, end)) > 0) {
    begin *= 2;
    end *= 2;
  }

  const beginValue = poly(xs, begin);
  const endValue = poly(xs, end);
  const beginSign = Math.sign(beginValue);

  // Keep the point with the smallest residual seen so far.
  let best = begin;
  let bestResidual = Math.abs(beginValue);
  if (Math.abs(endValue) < bestResidual) {
    best = end;
    bestResidual = Math.abs(endValue);
  }

  // Bisect until the zero is exact or no double is left between the bounds.
  while (bestResidual > 0) {
    const center = (begin + end) / 2;
    if (center === begin || center === end) {
      break;
    }
    const value = poly(xs, center);
    if (Math.abs(value) < bestResidual) {
      best = center;
      bestResidual = Math.abs(value);
    }
    if (Math.sign(value) === beginSign) {
      begin = center;
    } else {
      end = center;
    }
  }
  return best;
}
