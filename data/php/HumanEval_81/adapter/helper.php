function test_show(mixed $value): string
{
    return (string) json_encode($value, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES | JSON_INVALID_UTF8_SUBSTITUTE | JSON_PARTIAL_OUTPUT_ON_ERROR);
}

function test_check(int $c, array $grades, array $expected): void
{
    $result = numerical_letter_grade($grades);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . test_show($result) . ", expected " . test_show($expected) . "\n");
        exit(1);
    }
}
