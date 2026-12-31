function check(c, arr, expected) {
  const show = (value) =>
    JSON.stringify(value, (_, v) => (typeof v === "bigint" ? `${v}n` : v));
  const result = solution.sortArray(arr);
  try {
    assert.deepStrictEqual(result, expected);
  } catch {
    throw new Error(`case ${c}: got ${show(result)}, expected ${show(expected)}`);
  }
}
