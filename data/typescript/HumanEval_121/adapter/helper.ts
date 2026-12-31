function check(c: number, lst: number[], expected: number): void {
  const shown = JSON.stringify(lst);
  const result = solution.solution(lst);
  if (result !== expected) {
    throw new Error(`case ${c}: solution(${shown}) returned ${String(result)}, expected ${String(expected)}`);
  }
}
