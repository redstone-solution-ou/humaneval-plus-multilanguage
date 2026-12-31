function check(c, fileName, expected) {
  const result = solution.fileNameCheck(fileName);
  if (result !== expected) {
    let shown;
    try {
      shown = typeof result === "string" ? JSON.stringify(result) : String(result);
    } catch {
      shown = typeof result;
    }
    throw new Error(`case ${c}: got ${shown}, expected ${JSON.stringify(expected)}`);
  }
}
