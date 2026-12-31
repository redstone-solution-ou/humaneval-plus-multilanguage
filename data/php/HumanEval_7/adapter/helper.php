function test_format(mixed $value): string
{
    return var_export($value, true);
}

function test_check(int $c, array $strings, string $substring, array $expected): void
{
    try {
        $result = filter_by_substring($strings, $substring);
    } catch (\Throwable $e) {
        fwrite(STDERR, "case $c: threw " . get_class($e) . ": " . $e->getMessage()
            . ", expected " . test_format($expected) . "\n");
        exit(1);
    }
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . test_format($result)
            . ", expected " . test_format($expected) . "\n");
        exit(1);
    }
}
