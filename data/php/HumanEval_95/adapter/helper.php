function test_check(int $c, array $dict, bool $expected): void
{
    $result = check_dict_case($dict);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true) . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
