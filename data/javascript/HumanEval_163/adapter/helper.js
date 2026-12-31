function check(c, a, b, expected) {
  const result = solution.generateIntegers(a, b);
  try {
    assert.deepStrictEqual(result, expected);
  } catch {
    let shown;
    try {
      shown = JSON.stringify(result);
    } catch {
      shown = String(result);
    }
    throw new Error(`case ${c}: got ${shown}, expected ${JSON.stringify(expected)}`);
  }
}
