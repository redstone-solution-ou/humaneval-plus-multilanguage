function test_check(int $c, int $n, int $expected): void
{
    $result = car_race_collision($n);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
