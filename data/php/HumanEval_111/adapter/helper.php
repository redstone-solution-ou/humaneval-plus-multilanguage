function test_check(int $c, string $letters, array $expected): void
{
    $result = histogram($letters);
    $sortedResult = $result;
    $sortedExpected = $expected;
    ksort($sortedResult, SORT_STRING);
    ksort($sortedExpected, SORT_STRING);
    if ($sortedResult !== $sortedExpected) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
