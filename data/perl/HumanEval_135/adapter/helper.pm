sub check {
    my ($c, $arr, $expected) = @_;
    my $got = Solution::can_arrange($arr);
    if (!defined $got || ref $got || "$got" ne "$expected") {
        my $shown = defined $got ? "$got" : 'undef';
        fail("case $c: got $shown, expected $expected");
    }
    return;
}
