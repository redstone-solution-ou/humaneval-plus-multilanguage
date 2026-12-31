sub show_bool {
    my ($value) = @_;
    return $value ? "true" : "false";
}

sub check {
    my ($c, $s0, $s1, $expected) = @_;
    my $result;
    my $ok = eval { $result = Solution::same_chars($s0, $s1); 1 };
    if (!$ok) {
        my $error = $@;
        chomp $error;
        fail("case $c: died with '$error', expected " . show_bool($expected));
        return;
    }
    if (!!$result ne !!$expected) {
        fail("case $c: got " . show_bool($result) . ", expected " . show_bool($expected));
    }
    return;
}
