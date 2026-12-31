function check(c, grades, expected) {
  const result = solution.numericalLetterGrade(grades);
  const matches =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((letter, i) => result[i] === letter);
  if (!matches) {
    const shown = Array.isArray(result)
      ? `[${result.map((x) => (typeof x === "string" ? JSON.stringify(x) : String(x))).join(", ")}]`
      : String(result);
    throw new Error(`case ${c}: got ${shown}, expected ${JSON.stringify(expected)}`);
  }
}
