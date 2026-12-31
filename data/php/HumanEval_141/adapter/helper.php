function test_check(int $c, string $fileName, string $expected): void
{
    $result = file_name_check($fileName);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true) . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
