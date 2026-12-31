function test_check(int $c, string $parenString, array $expected): void
{
    $result = separate_paren_groups($parenString);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true) . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
