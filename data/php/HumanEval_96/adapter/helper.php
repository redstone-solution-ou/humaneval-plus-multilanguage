function test_check(int $c, int $n, array $expected): void
{
    try {
        $actual = count_up_to($n);
    } catch (\Throwable $e) {
        fwrite(STDERR, "case $c: count_up_to($n) threw " . get_class($e) . ": " . $e->getMessage()
            . ", expected " . json_encode($expected) . "\n");
        exit(1);
    }
    if ($actual !== $expected) {
        fwrite(STDERR, "case $c: count_up_to($n) returned " . var_export($actual, true)
            . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
