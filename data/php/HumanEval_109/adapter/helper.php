function test_check(int $c, array $arr, bool $expected): void
{
    $result = move_one_ball($arr);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
