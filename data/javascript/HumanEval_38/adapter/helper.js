function check(c, s, expected) {
  const result = solution.decodeCyclic(s);
  if (result !== expected) {
    let shown;
    try {
      shown = typeof result === "string" ? JSON.stringify(result) : String(result);
    } catch {
      shown = `a value of type ${typeof result}`;
    }
    throw new Error(`case ${c}: got ${shown}, expected ${JSON.stringify(expected)}`);
  }
}
