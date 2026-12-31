function test_matches(int|float $result, int|float $expected): bool
{
    if (is_float($expected)) {
        return abs($result - $expected) <= 1e-06 + 1e-7 * abs($expected);
    }

    return $result == $expected;
}

function test_check(int $c, array $numbers, int|float $expected): void
{
    $result = median($numbers);
    if (!test_matches($result, $expected)) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
