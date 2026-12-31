function check(c, lst1, lst2, expected) {
  const result = solution.exchange(lst1, lst2);
  if (result !== expected) {
    let shown;
    try {
      shown = JSON.stringify(result);
    } catch {
      shown = String(result);
    }
    throw new Error(`case ${c}: got ${shown}, expected ${JSON.stringify(expected)}`);
  }
}
