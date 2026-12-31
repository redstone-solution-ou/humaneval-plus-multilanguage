function test_same_number(mixed $result, int|float $expected): bool
{
    if (is_int($expected)) {
        return $result === $expected;
    }
    if (!is_int($result) && !is_float($result)) {
        return false;
    }

    return abs($result - $expected) <= 1e-06 + 1e-7 * abs($expected);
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

function test_format(mixed $value): string
{
    return (string) json_encode($value, JSON_PRESERVE_ZERO_FRACTION | JSON_PARTIAL_OUTPUT_ON_ERROR);
}

function test_check(int $c, array $xs, array $expected): void
{
    $result = derivative($xs);
    if (!test_same_list($result, $expected)) {
        fwrite(STDERR, "case $c: got " . test_format($result) . ", expected " . test_format($expected) . "\n");
        exit(1);
    }
}
