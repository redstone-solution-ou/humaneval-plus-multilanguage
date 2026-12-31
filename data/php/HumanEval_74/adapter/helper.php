function test_format(mixed $value): string
{
    $json = json_encode($value, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);

    return $json === false ? var_export($value, true) : $json;
}

function test_check(int $c, array $lst1, array $lst2, array $expected): void
{
    try {
        $result = total_match($lst1, $lst2);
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
