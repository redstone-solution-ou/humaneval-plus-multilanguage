function test_check(int $c, \BcMath\Number $x, \BcMath\Number $shift, string $expected): void
{
    $result = circular_shift($x, $shift);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true) . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
