sub check {
    my ($c, $n, $expected) = @_;
    my $got = eval { Solution::is_equal_to_sum_even($n) };
    if (my $err = $@) {
        chomp $err;
        fail("case $c: died: $err, expected " . ($expected ? "true" : "false"));
        return;
    }
    if (!!$got ne !!$expected) {
        my $shown = !defined $got ? "undef" : $got ? "true ($got)" : "false ($got)";
        fail("case $c: got $shown, expected " . ($expected ? "true" : "false"));
    }
    return;
}
