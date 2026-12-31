function check(c: number, fileName: string, expected: string): void {
  const result: string = solution.fileNameCheck(fileName);
  if (result !== expected) {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
