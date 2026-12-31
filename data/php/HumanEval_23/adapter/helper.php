function test_check(int $c, string $string, int $expected): void
{
    $result = string_length($string);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: string_length(" . var_export($string, true) . ") returned "
                . var_export($result, true) . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
