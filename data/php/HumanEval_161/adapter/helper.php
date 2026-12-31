function test_check(int $c, string $s, string $expected): void
{
    try {
        $result = solve($s);
    } catch (\Throwable $e) {
        fwrite(STDERR, "case $c: unexpected " . get_class($e) . ": " . $e->getMessage()
            . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true)
            . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
