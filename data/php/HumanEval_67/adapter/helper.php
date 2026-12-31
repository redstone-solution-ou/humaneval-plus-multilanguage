function test_check(int $c, string $s, int $n, int $expected): void
{
    $result = fruit_distribution($s, $n);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true) . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
