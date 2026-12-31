sub show {
    my ($value) = @_;
    return defined $value ? "$value" : 'undef';
}

sub check {
    my ($c, $n, $expected) = @_;
    my $got = eval { Solution::sum_to_n($n) };
    if (my $err = $@) {
        chomp $err;
        fail("case $c: died: $err, expected " . show($expected));
        return;
    }
    # Both values are compared as decimal integers, so the match is exact.
    if (!defined $got || ref $got || "$got" ne "$expected") {
        fail("case $c: got " . show($got) . ", expected " . show($expected));
    }
    return;
}
