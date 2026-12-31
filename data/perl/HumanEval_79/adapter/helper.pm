use Math::BigInt;

sub check {
    my ($c, $decimal, $expected) = @_;
    my $got = Solution::decimal_to_binary($decimal);
    return if defined $got && !ref $got && $got eq $expected;
    my $shown = defined $got ? "\"$got\"" : 'undef';
    fail("case $c: got $shown, expected \"$expected\"");
    return;
}
