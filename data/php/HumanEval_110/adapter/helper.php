function test_check(int $c, array $lst1, array $lst2, string $expected): void
{
    $result = exchange($lst1, $lst2);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true) . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
