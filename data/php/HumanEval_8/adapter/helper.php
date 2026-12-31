function test_check(int $c, array $numbers, array $expected): void
{
    try {
        $result = sum_product($numbers);
    } catch (\Throwable $e) {
        fwrite(STDERR, "case $c: got exception " . get_class($e) . ": " . $e->getMessage()
            . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true)
            . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
