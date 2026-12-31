function test_check(int $c, string $s, int $n, array $expected): void
{
    $result = select_words($s, $n);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true)
            . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
