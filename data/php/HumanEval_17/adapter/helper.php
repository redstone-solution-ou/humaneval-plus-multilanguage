function test_check(int $c, string $musicString, array $expected): void
{
    $result = parse_music($musicString);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . json_encode($result) . ", expected " . json_encode($expected) . "\n");
        exit(1);
    }
}
