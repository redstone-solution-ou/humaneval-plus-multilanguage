function test_format(mixed $value): string
{
    return json_encode($value, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES | JSON_INVALID_UTF8_SUBSTITUTE | JSON_PARTIAL_OUTPUT_ON_ERROR);
}

function test_check(int $c, string $planet1, string $planet2, array $expected): void
{
    $result = planets_between($planet1, $planet2);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . test_format($result) . ", expected " . test_format($expected) . "\n");
        exit(1);
    }
}
