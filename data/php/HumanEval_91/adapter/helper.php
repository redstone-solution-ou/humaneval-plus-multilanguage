function test_check(int $c, string $text, int $expected): void
{
    $result = is_bored($text);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true) . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
