function test_close(float $result, float $expected): bool
{
    if ($result === $expected) {
        return true;
    }

    return abs($result - $expected) <= 1e-06 + 1e-7 * abs($expected);
}

function test_check(int $c, float $number, float $expected): void
{
    try {
        $result = truncate_number($number);
    } catch (\Throwable $e) {
        fwrite(STDERR, "case $c: threw " . get_class($e) . ": " . $e->getMessage()
            . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
    if (!test_close($result, $expected)) {
        fwrite(STDERR, "case $c: got " . var_export($result, true)
            . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
