function check(c: number, input: string, expected: Map<string, number>): void {
  const result = solution.histogram(input);
  let same = result instanceof Map && result.size === expected.size;
  if (same) {
    for (const [letter, count] of expected) {
      if (result.get(letter) !== count) {
        same = false;
        break;
      }
    }
  }
  if (!same) {
    const shown = result instanceof Map ? JSON.stringify([...result]) : String(result);
    throw new Error(
      `case ${c}: got entries ${shown}, expected entries ${JSON.stringify([...expected])}`,
    );
  }
}
