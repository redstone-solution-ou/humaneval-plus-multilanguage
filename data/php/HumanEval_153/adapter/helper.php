function test_check(int $c, string $className, array $extensions, string $expected): void
{
    $result = strongest_extension($className, $extensions);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
