function evaluate(xs, x) {
  let sum = 0;
  for (let i = 0; i < xs.length; i++) sum += xs[i] * Math.pow(x, i);
  return sum;
}

function check(c, xs, expected) {
  const result = solution.findZero([...xs]);
  let ok = false;
  let value = NaN;
  if (typeof result === "number" && Number.isFinite(result)) {
    value = evaluate(xs, result);
    if (Math.abs(value) <= 1e-4) {
      ok = true;
    } else {
      const d = 1e-6 * Math.max(1, Math.abs(result));
      const below = evaluate(xs, result - d);
      const above = evaluate(xs, result + d);
      ok =
        below === 0 ||
        above === 0 ||
        (below < 0 && above > 0) ||
        (below > 0 && above < 0);
    }
  }
  if (!ok) {
    throw new Error(
      `case ${c}: findZero returned ${String(result)}, where the value of the sum is ${value}; expected a zero such as ${expected}`,
    );
  }
}
