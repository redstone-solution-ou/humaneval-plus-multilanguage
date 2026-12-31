function test_check(int $c, int $x, int $y, int $expected): void
{
    try {
        $result = choose_num($x, $y);
    } catch (\Throwable $e) {
        fwrite(STDERR, "case $c: choose_num($x, $y) threw " . get_class($e) . ": " . $e->getMessage() . ", expected $expected\n");
        exit(1);
    }
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: choose_num($x, $y) returned " . var_export($result, true) . ", expected $expected\n");
        exit(1);
    }
}
