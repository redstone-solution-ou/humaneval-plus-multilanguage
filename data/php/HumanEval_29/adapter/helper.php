function test_format(mixed $value): string
{
    $json = json_encode($value, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES | JSON_INVALID_UTF8_SUBSTITUTE);

    return $json === false ? var_export($value, true) : $json;
}

function test_check(int $c, array $strings, string $prefix, array $expected): void
{
    try {
        $result = filter_by_prefix($strings, $prefix);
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
