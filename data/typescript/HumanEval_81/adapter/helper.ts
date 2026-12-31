function check(c: number, grades: number[], expected: string[]): void {
  const shown = JSON.stringify(grades);
  const result = solution.numericalLetterGrade(grades);
  try {
    assert.deepStrictEqual(result, expected);
  } catch {
    throw new Error(
      `case ${c}: numericalLetterGrade(${shown}) returned ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
