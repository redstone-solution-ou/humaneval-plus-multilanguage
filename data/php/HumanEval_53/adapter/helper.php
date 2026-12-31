function test_check(int $c, string $x, string $y, string $expected): void
{
    $result = (string) add(new \BcMath\Number($x), new \BcMath\Number($y));
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got $result, expected $expected\n");
        exit(1);
    }
}
