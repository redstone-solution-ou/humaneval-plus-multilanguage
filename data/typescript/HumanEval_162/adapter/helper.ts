function check(c: number, text: string, expected: string | null): void {
  const result: string | null = solution.stringToMd5(text);
  if (result !== expected) {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
