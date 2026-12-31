function test_format(mixed $value): string
{
    return (string) json_encode(
        $value,
        JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES | JSON_INVALID_UTF8_SUBSTITUTE | JSON_PARTIAL_OUTPUT_ON_ERROR
    );
}

function test_check(int $c, array $lst, array $expected): void
{
    $result = sorted_list_sum($lst);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: got " . test_format($result) . ", expected " . test_format($expected) . "\n"
        );
        exit(1);
    }
}
