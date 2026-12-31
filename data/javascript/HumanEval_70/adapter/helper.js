function check(c, lst, expected) {
  const result = solution.strangeSortList(lst);
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((value, i) => result[i] === value);
  if (!ok) {
    const shown = Array.isArray(result) ? `[${result.map(String).join(", ")}]` : String(result);
    throw new Error(`case ${c}: got ${shown}, expected [${expected.join(", ")}]`);
  }
}
