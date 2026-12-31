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
  // Isolate every real zero, then keep the candidate where the polynomial is
  // the closest to 0.
  let best = 0;
  let bestError = Infinity;
  for (const x of zeroCandidates(xs)) {
    const error = Math.abs(poly(xs, x));
    if (error < bestError) {
      best = x;
      bestError = error;
    }
  }
  return best;
}

function horner(cs, x) {
  let value = 0;
  for (let i = cs.length - 1; i >= 0; i--) value = value * x + cs[i];
  return value;
}

// The real zeros of a polynomial lie between the zeros of its derivative:
// bisect on each interval between two consecutive critical points.
function zeroCandidates(coefficients) {
  const cs = coefficients.slice();
  while (cs.length > 1 && cs[cs.length - 1] === 0) cs.pop();
  const n = cs.length - 1;
  if (n < 1) return [];
  if (n === 1) return [-cs[0] / cs[1]];
  const derivative = cs.slice(1).map((c, i) => c * (i + 1));
  // The bound of Cauchy: each zero is in [-bound, bound].
  let bound = 0;
  for (let i = 0; i < n; i++) bound = Math.max(bound, Math.abs(cs[i] / cs[n]));
  bound += 1;
  const critical = zeroCandidates(derivative)
    .filter((x) => x > -bound && x < bound)
    .sort((a, b) => a - b);
  const points = [-bound, ...critical, bound];
  const zeros = [...critical];
  for (let i = 0; i + 1 < points.length; i++) {
    let begin = points[i];
    let end = points[i + 1];
    const beginSign = Math.sign(horner(cs, begin));
    const endSign = Math.sign(horner(cs, end));
    if (beginSign === 0 || endSign === 0 || beginSign === endSign) continue;
    while (true) {
      const center = (begin + end) / 2;
      if (center <= begin || center >= end) break;
      const sign = Math.sign(horner(cs, center));
      if (sign === 0) {
        begin = center;
        end = center;
        break;
      }
      if (sign === beginSign) begin = center;
      else end = center;
    }
    zeros.push(begin, end);
  }
  return zeros;
}
