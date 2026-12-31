use Math::BigInt;

sub check {
    my ($c, $value, $expected) = @_;
    my $got = Solution::closest_integer($value);
    my $got_text = defined $got ? "$got" : 'undef';
    if ($got_text ne "$expected") {
        fail("case $c: got $got_text, expected $expected");
    }
    return;
}
