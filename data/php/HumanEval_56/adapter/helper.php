function test_check(int $c, string $brackets, bool $expected): void
{
    $result = correct_bracketing($brackets);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
