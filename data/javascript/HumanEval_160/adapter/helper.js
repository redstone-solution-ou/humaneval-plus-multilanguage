function check(c, operators, operands, expected) {
  const show = (value) => (typeof value === "bigint" ? `${value}n` : String(value));
  const result = solution.doAlgebra(operators, operands);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${show(result)}, expected ${show(expected)}`);
  }
}
