function test_check(int $c, int $n, bool $expected): void
{
    $result = is_prime($n);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: is_prime($n) returned " . var_export($result, true)
            . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
