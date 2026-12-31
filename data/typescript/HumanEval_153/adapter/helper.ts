function check(c: number, className: string, extensions: string[], expected: string): void {
  const result = solution.strongestExtension(className, extensions);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`);
  }
}
