function test_check(int $c, string $value, string $expected): void
{
    $result = closest_integer($value);
    if ($result->compare($expected) !== 0) {
        fwrite(STDERR, "case $c: got $result, expected $expected\n");
        exit(1);
    }
}
