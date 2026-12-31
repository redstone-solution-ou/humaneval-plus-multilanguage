function test_close(float $result, float $expected): bool
{
    if ($result === $expected) {
        return true;
    }
    if (is_nan($expected)) {
        return is_nan($result);
    }
    if (!is_finite($result) || !is_finite($expected)) {
        return false;
    }

    return abs($result - $expected) <= 1e-06 + 1e-7 * abs($expected);
}

function test_check(int $c, array $numbers, float $expected): void
{
    $result = mean_absolute_deviation($numbers);
    if (!test_close($result, $expected)) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n",
        );
        exit(1);
    }
}
