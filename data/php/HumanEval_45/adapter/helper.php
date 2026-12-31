function test_close(float $result, float $expected): bool
{
    if (is_nan($expected)) {
        return is_nan($result);
    }
    if (!is_finite($expected) || !is_finite($result)) {
        return $result === $expected;
    }
    return abs($result - $expected) <= 1e-06 + 1e-7 * abs($expected);
}

function test_check(int $c, float $a, float $h, float $expected): void
{
    $result = triangle_area($a, $h);
    if (!test_close($result, $expected)) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
