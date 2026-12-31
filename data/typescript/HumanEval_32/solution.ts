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
  const tolerance = 1e-5;

  // Keep the point with the smallest residual seen so far.
  let best = 0;
  let bestResidual = Infinity;
  const evaluate = (x: number): number => {
    const value = poly(xs, x);
    if (Math.abs(value) < bestResidual) {
      best = x;
      bestResidual = Math.abs(value);
    }
    return value;
  };

  // Newton's method, starting from 0.
  const dxs = xs.slice(1).map((coeff, i) => coeff * (i + 1));
  let x = 0;
  for (let iter = 0; iter < 1000; iter++) {
    const fx = evaluate(x);
    if (Math.abs(fx) < tolerance) {
      return x;
    }
    const next = x - fx / poly(dxs, x);
    if (!Number.isFinite(next) || next === x) {
      break;
    }
    x = next;
  }

  // Newton's method did not settle (rounding errors, or a flat region):
  // look for sign changes, from the zeros of small magnitude (where the
  // rounding errors are the smallest) to the large ones, and bisect each
  // one until no double is left between the bounds.
  const bisect = (lo: number, loValue: number, hi: number): void => {
    for (;;) {
      const center = (lo + hi) / 2;
      if (center === lo || center === hi) {
        return;
      }
      const value = evaluate(center);
      if (value === 0) {
        return;
      }
      if (Math.sign(value) === Math.sign(loValue)) {
        lo = center;
        loValue = value;
      } else {
        hi = center;
      }
    }
  };

  const atZero = evaluate(0);
  let previous = [0, 0];
  let previousValues = [atZero, atZero];
  for (let step = 1e-6; step < 1e8 && bestResidual >= tolerance; step *= 1.1) {
    const current = [step, -step];
    const currentValues = [evaluate(step), evaluate(-step)];
    for (let side = 0; side < 2; side++) {
      if (Math.sign(previousValues[side]) * Math.sign(currentValues[side]) < 0) {
        bisect(previous[side], previousValues[side], current[side]);
      }
    }
    previous = current;
    previousValues = currentValues;
  }
  return best;
}
