function test_check(int $c, int $n, int $m, string|int $expected): void
{
    $result = rounded_avg($n, $m);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true) . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
