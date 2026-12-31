function test_check(int $c, string $s, string $chars, array $expected): void
{
    $result = reverse_delete($s, $chars);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
