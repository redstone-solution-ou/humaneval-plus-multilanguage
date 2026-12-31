function test_check(int $c, int $a, int $b, int $expected): void
{
    try {
        $result = multiply($a, $b);
    } catch (\Throwable $e) {
        fwrite(STDERR, "case $c: multiply($a, $b) threw " . get_class($e) . ": " . $e->getMessage() . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: multiply($a, $b) returned " . var_export($result, true) . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
