function test_same(mixed $actual, mixed $expected): bool
{
    if (is_float($expected)) {
        if (!is_float($actual) && !is_int($actual)) {
            return false;
        }
        $actual = (float) $actual;
        if (is_nan($expected)) {
            return is_nan($actual);
        }
        if (is_infinite($expected) || is_infinite($actual)) {
            return $actual === $expected;
        }
        return abs($actual - $expected) <= 1e-06 + 1e-7 * abs($expected);
    }
    return $actual === $expected;
}

function test_same_list(array $actual, array $expected): bool
{
    if (!array_is_list($actual) || count($actual) !== count($expected)) {
        return false;
    }
    foreach ($expected as $i => $value) {
        if (!test_same($actual[$i], $value)) {
            return false;
        }
    }
    return true;
}

function test_show(mixed $value): string
{
    return (string) json_encode(
        $value,
        JSON_PRESERVE_ZERO_FRACTION | JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES | JSON_PARTIAL_OUTPUT_ON_ERROR
    );
}

function test_check(int $c, array $values, array $expected): void
{
    $actual = sort_third($values);
    if (!test_same_list($actual, $expected)) {
        fwrite(STDERR, "case $c: got " . test_show($actual) . ", expected " . test_show($expected) . "\n");
        exit(1);
    }
}
