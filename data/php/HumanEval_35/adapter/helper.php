function test_same(int|float $result, int|float $expected): bool
{
    if ($result === $expected) {
        return true;
    }
    if (is_float($expected)) {
        return abs($result - $expected) <= 1e-06 + 1e-7 * abs($expected);
    }
    return false;
}

function test_check(int $c, array $l, int|float $expected): void
{
    $result = max_element($l);
    if (!test_same($result, $expected)) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
