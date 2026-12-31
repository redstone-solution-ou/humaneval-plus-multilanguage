function test_format(mixed $value): string
{
    $json = json_encode($value, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES | JSON_PRESERVE_ZERO_FRACTION);
    return $json === false ? var_export($value, true) : $json;
}

function test_check(int $c, array $arr, array $expected): void
{
    try {
        $result = by_length($arr);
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
