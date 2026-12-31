function check(c, num, expected) {
  const show = (value) =>
    JSON.stringify(value, (_key, v) => (typeof v === "bigint" ? `${v}n` : v));
  const result = solution.evenOddCount(num);
  try {
    assert.deepStrictEqual(result, expected);
  } catch {
    throw new Error(
      `case ${c}: evenOddCount(${num}n) returned ${show(result)}, expected ${show(expected)}`,
    );
  }
}
