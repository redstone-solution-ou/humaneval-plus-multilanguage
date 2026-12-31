function test_check(int $c, string $text, bool $expected): void
{
    $result = check_if_last_char_is_a_letter($text);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
