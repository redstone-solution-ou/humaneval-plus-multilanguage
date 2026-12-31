function test_check(int $c, int $n, int $p, int $expected): void
{
    try {
        $result = modp($n, $p);
    } catch (\Throwable $e) {
        fwrite(STDERR, "case $c: modp($n, $p) threw " . get_class($e) . ": " . $e->getMessage() . ", expected $expected\n");
        exit(1);
    }
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: modp($n, $p) returned " . var_export($result, true) . ", expected $expected\n");
        exit(1);
    }
}
