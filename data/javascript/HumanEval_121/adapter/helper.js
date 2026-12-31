function check(c, lst, expected) {
  const result = solution.solution(lst);
  if (result !== expected) {
    const shown = typeof result === "bigint" ? `${result}n` : JSON.stringify(result);
    throw new Error(`case ${c}: got ${shown}, expected ${expected}`);
  }
}
