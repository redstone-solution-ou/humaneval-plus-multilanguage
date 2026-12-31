function test_same(mixed $result, mixed $expected): bool
{
    if ($result === $expected) {
        return true;
    }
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
        if (!is_int($result) && !is_float($result)) {
            return false;
        }
        if (is_nan($expected)) {
            return is_nan((float) $result);
        }
        if (!is_finite($expected) || !is_finite((float) $result)) {
            return false;
        }
        return abs($result - $expected) <= 1e-06 + 1e-7 * abs($expected);
    }
    if (is_int($expected)) {
        return is_float($result) && $result == $expected;
    }
    return false;
}

function test_check(int $c, array $l, array $expected): void
{
    $result = unique($l);
    if (!test_same($result, $expected)) {
        fwrite(STDERR, "case $c: got " . var_export($result, true)
            . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
