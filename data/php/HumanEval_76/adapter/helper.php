function test_check(int $c, \BcMath\Number $x, \BcMath\Number $n, bool $expected): void
{
    $result = is_simple_power($x, $n);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: is_simple_power($x, $n) returned " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
