function test_check(int $c, string $word, string $expected): void
{
    $result = get_closest_vowel($word);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
