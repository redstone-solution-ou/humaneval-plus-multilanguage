function test_check(int $c, int|float $x, int|float $y, int|float $z, bool $expected): void
{
    $result = any_int($x, $y, $z);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
