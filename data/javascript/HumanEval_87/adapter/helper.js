function check(c, lst, x, expected) {
  const show = (value) =>
    JSON.stringify(value, (_, v) => (typeof v === "bigint" ? `${v}n` : v));
  const result = solution.getRow(lst, x);
  assert.deepEqual(
    result,
    expected,
    `case ${c}: got ${show(result)}, expected ${show(expected)}`,
  );
}
