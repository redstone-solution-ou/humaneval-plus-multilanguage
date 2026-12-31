function test_check(int $c, array $words, string $expected): void
{
    $result = find_max($words);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true) . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
