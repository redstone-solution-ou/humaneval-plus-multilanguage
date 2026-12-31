function test_close(float $result, float $expected): bool
{
    return abs($result - $expected) <= 1e-06 + 1e-7 * abs($expected);
}

function test_check(int $c, float $sideA, float $sideB, float $sideC, float $expected): void
{
    $result = triangle_area($sideA, $sideB, $sideC);
    if (!test_close($result, $expected)) {
        fwrite(STDERR, "case $c: got " . var_export($result, true) . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
