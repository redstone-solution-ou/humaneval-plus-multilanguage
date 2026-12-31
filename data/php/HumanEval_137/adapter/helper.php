function test_same(int|float|string|null $result, int|float|string|null $expected): bool
{
    if ($result === $expected) {
        return true;
    }
    if (is_float($result) && is_float($expected) && is_finite($result) && is_finite($expected)) {
        return abs($result - $expected) <= 1e-06 + 1e-7 * abs($expected);
    }
    return false;
}

function test_check(int $c, int|float|string $a, int|float|string $b, int|float|string|null $expected): void
{
    $result = compare_one($a, $b);
    if (!test_same($result, $expected)) {
        fwrite(STDERR, "case $c: got " . var_export($result, true) . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
