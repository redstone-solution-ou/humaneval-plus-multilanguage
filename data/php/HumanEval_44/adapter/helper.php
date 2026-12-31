function test_check(int $c, int $x, int $base, string $expected): void
{
    try {
        $result = change_base($x, $base);
    } catch (\Throwable $e) {
        fwrite(STDERR, "case $c: change_base($x, $base) threw " . get_class($e) . ": " . $e->getMessage()
            . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: change_base($x, $base) returned " . var_export($result, true)
            . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
