function test_check(int $c, int $n, int $x, int $y, int $expected): void
{
    try {
        $result = x_or_y($n, $x, $y);
    } catch (\Throwable $e) {
        fwrite(STDERR, "case $c: threw " . get_class($e) . ": " . $e->getMessage()
            . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true)
            . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
