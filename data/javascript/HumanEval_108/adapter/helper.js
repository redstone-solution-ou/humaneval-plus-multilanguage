function check(c, arr, expected) {
  const result = solution.countNums(arr);
  if (result !== expected) {
    throw new Error(
      `case ${c}: got ${String(result)} (${typeof result}), expected ${expected}`,
    );
  }
}
