function check(c: number, lst1: number[], lst2: number[], expected: string): void {
  const result: string = solution.exchange(lst1, lst2);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`);
  }
}
