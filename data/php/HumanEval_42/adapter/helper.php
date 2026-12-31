function test_same_number(mixed $actual, int|float $expected): bool
{
    if (is_int($expected)) {
        return $actual === $expected;
    }
    if (!is_int($actual) && !is_float($actual)) {
        return false;
    }
    return $actual === $expected
        || abs($actual - $expected) <= 1e-06 + 1e-7 * abs($expected);
}

function test_same_list(array $actual, array $expected): bool
{
    if (!array_is_list($actual) || count($actual) !== count($expected)) {
        return false;
    }
    foreach ($expected as $i => $value) {
        if (!test_same_number($actual[$i], $value)) {
            return false;
        }
    }
    return true;
}

function test_check(int $c, array $numbers, array $expected): void
{
    $actual = incr_list($numbers);
    if (!test_same_list($actual, $expected)) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($actual, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
