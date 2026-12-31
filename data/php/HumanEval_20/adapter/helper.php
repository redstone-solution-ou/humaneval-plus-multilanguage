function test_close(mixed $result, float $expected): bool
{
    if (!is_float($result) && !is_int($result)) {
        return false;
    }
    $value = (float) $result;

    return $value === $expected
        || abs($value - $expected) <= 1e-06 + 1e-7 * abs($expected);
}

function test_same(array $result, array $expected): bool
{
    if (!array_is_list($result) || count($result) !== count($expected)) {
        return false;
    }
    foreach ($expected as $i => $value) {
        if (!test_close($result[$i], $value)) {
            return false;
        }
    }

    return true;
}

function test_check(int $c, array $numbers, array $expected): void
{
    $result = find_closest_elements($numbers);
    if (!test_same($result, $expected)) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
