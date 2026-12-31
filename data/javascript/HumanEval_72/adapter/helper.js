function check(c, q, w, expected) {
  const shown = JSON.stringify(q);
  const result = solution.willItFly(q, w);
  if (result !== expected) {
    throw new Error(
      `case ${c}: willItFly(${shown}, ${w}) returned ${String(result)}, expected ${expected}`,
    );
  }
}
