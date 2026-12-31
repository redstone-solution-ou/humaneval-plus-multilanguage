function check(c: number, musicString: string, expected: number[]): void {
  const result = solution.parseMusic(musicString);
  assert.deepStrictEqual(
    result,
    expected,
    `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
  );
}
