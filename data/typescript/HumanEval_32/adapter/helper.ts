function sumOfTerms(xs: number[], x: number): number {
  let value = 0;
  for (let i = 0; i < xs.length; i++) {
    value += xs[i] * Math.pow(x, i);
  }
  return value;
}

function check(c: number, xs: number[], expected: number): void {
  const result = solution.findZero(xs.slice());
  const value = sumOfTerms(xs, result);
  if (Math.abs(value) <= 1e-4) {
    return;
  }
  if (Number.isFinite(result)) {
    const d = 1e-6 * Math.max(1, Math.abs(result));
    const below = sumOfTerms(xs, result - d);
    const above = sumOfTerms(xs, result + d);
    if (below === 0 || above === 0 || (below < 0 && above > 0) || (below > 0 && above < 0)) {
      return;
    }
  }
  throw new Error(
    `case ${c}: findZero(${JSON.stringify(xs)}) returned ${result}, where the sum of the terms is ${value}; expected a zero, for example ${expected}`,
  );
}
