function test_check(int $c, array $grid, int $k, array $expected): void
{
    try {
        $result = min_path($grid, $k);
    } catch (\Throwable $e) {
        fwrite(STDERR, "case $c: threw " . get_class($e) . ": " . $e->getMessage()
            . ", expected " . json_encode($expected) . "\n");
        exit(1);
    }
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true)
            . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
