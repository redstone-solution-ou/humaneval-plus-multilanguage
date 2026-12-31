function test_check(int $c, float $sideA, float $sideB, float $sideC, bool $expected): void
{
    $result = right_angle_triangle($sideA, $sideB, $sideC);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
