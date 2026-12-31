function test_check(int $c, array $operators, array $operands, string $expected): void
{
    try {
        $result = do_algebra($operators, $operands);
    } catch (\Throwable $e) {
        fwrite(STDERR, "case $c: got exception " . get_class($e) . ": " . $e->getMessage() . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true) . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
