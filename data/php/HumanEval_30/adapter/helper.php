function test_same_number(mixed $result, int|float $expected): bool
{
    if ($result === $expected) {
        return true;
    }
    if (!is_float($expected) || !(is_int($result) || is_float($result))) {
        return false;
    }
    return is_finite($expected)
        && abs($result - $expected) <= 1e-06 + 1e-7 * abs($expected);
}

function test_same_list(array $result, array $expected): bool
{
    if (!array_is_list($result) || count($result) !== count($expected)) {
        return false;
    }
    foreach ($expected as $i => $value) {
        if (!test_same_number($result[$i], $value)) {
            return false;
        }
    }
    return true;
}

function test_check(int $c, array $numbers, array $expected): void
{
    $result = get_positive($numbers);
    if (!test_same_list($result, $expected)) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
