function test_check(int $c, array $numbers, bool $expected): void
{
    try {
        $actual = is_sorted($numbers);
    } catch (\Throwable $e) {
        fwrite(STDERR, "case $c: threw " . get_class($e) . ": " . $e->getMessage()
            . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
    if ($actual !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($actual, true)
            . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
