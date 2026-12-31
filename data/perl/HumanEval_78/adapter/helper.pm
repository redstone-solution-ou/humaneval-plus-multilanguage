sub check {
    my ($c, $num, $expected) = @_;
    my $got = Solution::hex_key($num);
    if (!defined $got || ref $got || $got ne $expected) {
        my $shown = defined $got ? "$got" : 'undef';
        fail("case $c: got $shown, expected $expected");
    }
    return;
}
