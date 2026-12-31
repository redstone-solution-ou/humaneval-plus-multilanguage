function test_same(mixed $result, mixed $expected): bool
{
    if (is_array($expected)) {
        if (!is_array($result) || !array_is_list($result) || count($result) !== count($expected)) {
            return false;
        }
        foreach ($expected as $i => $value) {
            if (!test_same($result[$i], $value)) {
                return false;
            }
        }
        return true;
    }
    if (is_float($expected)) {
        return (is_float($result) || is_int($result))
            && abs($result - $expected) <= 1e-06 + 1e-7 * abs($expected);
    }
    return $result === $expected;
}

function test_check(int $c, array $numbers, array $expected): void
{
    $result = sort_even($numbers);
    if (!test_same($result, $expected)) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true) . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
