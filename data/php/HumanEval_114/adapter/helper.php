function test_check(int $c, array $nums, int $expected): void
{
    $result = min_sub_array_sum($nums);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
