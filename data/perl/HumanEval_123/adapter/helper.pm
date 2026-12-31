use Math::BigInt;

sub show_value {
    my ($value) = @_;
    return 'undef' if !defined $value;
    return '[' . join(', ', map { defined $_ ? "$_" : 'undef' } @$value) . ']'
        if ref($value) eq 'ARRAY';
    return "$value";
}

sub same_list {
    my ($got, $expected) = @_;
    return 0 if ref($got) ne 'ARRAY';
    return 0 if @$got != @$expected;
    for my $i (0 .. $#$expected) {
        return 0 if !defined $got->[$i];
        return 0 if "$got->[$i]" ne "$expected->[$i]";
    }
    return 1;
}

sub check {
    my ($c, $n, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::get_odd_collatz($n); 1 }) {
        my $error = defined $@ ? "$@" : 'unknown error';
        chomp $error;
        fail("case $c: died with: $error, expected " . show_value($expected));
        return;
    }
    if (!same_list($got, $expected)) {
        fail("case $c: got " . show_value($got) . ", expected " . show_value($expected));
    }
    return;
}
