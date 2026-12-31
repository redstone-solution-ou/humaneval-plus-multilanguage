function test_check(int $c, string $s, int $expected): void
{
    $result = count_upper($s);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true) . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
