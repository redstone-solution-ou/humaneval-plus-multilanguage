function test_check(int $c, string $s0, string $s1, bool $expected): void
{
    $result = same_chars($s0, $s1);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
