function test_check(int $c, int $n, array $expected): void
{
    try {
        $result = factorize($n);
    } catch (\Throwable $e) {
        fwrite(STDERR, "case $c: factorize($n) threw " . get_class($e) . ": " . $e->getMessage()
            . ", expected " . json_encode($expected) . "\n");
        exit(1);
    }
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: factorize($n) returned " . var_export($result, true)
            . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
