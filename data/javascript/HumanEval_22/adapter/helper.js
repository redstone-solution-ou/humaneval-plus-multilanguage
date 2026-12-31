import { inspect } from "node:util";

function check(c, values, expected) {
  const result = solution.filterIntegers(values);
  try {
    assert.deepStrictEqual(result, expected);
  } catch {
    throw new Error(`case ${c}: got ${inspect(result)}, expected ${inspect(expected)}`);
  }
}
