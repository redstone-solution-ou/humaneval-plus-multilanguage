function test_check(int $c, string $a, string $b, bool $expected): void
{
    $result = cycpattern_check($a, $b);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true) . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
