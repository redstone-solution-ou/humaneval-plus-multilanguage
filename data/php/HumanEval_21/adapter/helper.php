function test_close(mixed $result, float $expected): bool
{
    if (!is_float($result) && !is_int($result)) {
        return false;
    }
    return (float) $result === $expected
        || abs($result - $expected) <= 1e-06 + 1e-7 * abs($expected);
}

function test_same(array $result, array $expected): bool
{
    if (!array_is_list($result) || count($result) !== count($expected)) {
        return false;
    }
    foreach ($expected as $i => $value) {
        if (!test_close($result[$i], (float) $value)) {
            return false;
        }
    }
    return true;
}

function test_check(int $c, array $numbers, array $expected): void
{
    $result = rescale_to_unit($numbers);
    if (!test_same($result, $expected)) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
