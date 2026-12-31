sub check {
    my ($c, $txt, $expected) = @_;
    my $result;
    my $ok = eval { $result = Solution::check_if_last_char_is_a_letter($txt); 1 };
    if (!$ok) {
        my $err = $@;
        chomp $err;
        fail("case $c: died with '$err', expected " . ($expected ? "true" : "false"));
        return;
    }
    if (!!$result ne !!$expected) {
        my $got = !defined $result ? "undef" : $result ? "true ('$result')" : "false ('$result')";
        fail("case $c: got $got, expected " . ($expected ? "true" : "false"));
    }
    return;
}
