function test_check(int $c, array $nums, int $expected): void
{
    try {
        $result = special_filter($nums);
    } catch (\Throwable $e) {
        fwrite(STDERR, "case $c: got exception " . get_class($e) . ": " . $e->getMessage()
            . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true)
            . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
