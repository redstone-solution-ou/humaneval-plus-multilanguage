function test_show(mixed $value): string
{
    return var_export($value, true);
}

function test_check(int $c, array $strings, ?string $expected): void
{
    try {
        $result = longest($strings);
    } catch (\Throwable $e) {
        fwrite(STDERR, "case $c: got exception " . get_class($e) . ": " . $e->getMessage()
            . ", expected " . test_show($expected) . "\n");
        exit(1);
    }
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . test_show($result)
            . ", expected " . test_show($expected) . "\n");
        exit(1);
    }
}
