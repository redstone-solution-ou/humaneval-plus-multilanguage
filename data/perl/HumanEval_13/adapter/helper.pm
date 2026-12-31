sub check {
    my ($c, $x, $y, $expected) = @_;
    my $result = eval { Solution::greatest_common_divisor($x, $y) };
    if (my $err = $@) {
        chomp $err;
        fail("case $c: died with: $err, expected $expected");
        return;
    }
    if (!defined $result || ref $result || "$result" ne "$expected") {
        my $got = defined $result ? "$result" : 'undef';
        fail("case $c: got $got, expected $expected");
    }
    return;
}
