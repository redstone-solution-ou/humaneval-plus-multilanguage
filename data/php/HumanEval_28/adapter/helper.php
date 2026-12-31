function test_repr(mixed $value): string
{
    $json = json_encode($value, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
    return $json === false ? var_export($value, true) : $json;
}

function test_check(int $c, array $strings, string $expected): void
{
    try {
        $result = concatenate($strings);
    } catch (\Throwable $e) {
        fwrite(STDERR, "case $c: threw " . get_class($e) . ": " . $e->getMessage()
            . ", expected " . test_repr($expected) . "\n");
        exit(1);
    }
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . test_repr($result)
            . ", expected " . test_repr($expected) . "\n");
        exit(1);
    }
}
