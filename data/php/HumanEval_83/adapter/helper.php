function test_check(int $c, int $n, string $expected): void
{
    $result = starts_one_ends($n);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: starts_one_ends($n) returned " . var_export($result, true)
            . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
