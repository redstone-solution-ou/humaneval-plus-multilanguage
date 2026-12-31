function test_check(int $c, array $strings, array $expected): void
{
    $result = odd_count($strings);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
            . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
