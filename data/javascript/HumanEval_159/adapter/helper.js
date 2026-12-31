function check(c, number, need, remaining, expected) {
  const result = solution.eat(number, need, remaining);
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((value, i) => result[i] === value);
  if (!ok) {
    let shown;
    try {
      shown = JSON.stringify(result);
    } catch {
      shown = String(result);
    }
    throw new Error(`case ${c}: got ${shown}, expected ${JSON.stringify(expected)}`);
  }
}
