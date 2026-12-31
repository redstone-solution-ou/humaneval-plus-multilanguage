function test_check(int $c, array $array, array $expected): void
{
    $result = sort_array($array);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . json_encode($result) . ", expected " . json_encode($expected) . "\n");
        exit(1);
    }
}
