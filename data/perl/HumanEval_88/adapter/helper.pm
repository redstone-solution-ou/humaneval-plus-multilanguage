sub show {
    my ($value) = @_;
    return 'undef' unless defined $value;
    return '[' . join(', ', map { show($_) } @$value) . ']' if ref($value) eq 'ARRAY';
    return "$value";
}

sub same_list {
    my ($got, $expected) = @_;
    return 0 unless ref($got) eq 'ARRAY';
    return 0 unless @$got == @$expected;
    for my $i (0 .. $#$expected) {
        return 0 unless defined $got->[$i] && !ref($got->[$i]);
        # Integers are compared by their decimal digits, so the check is exact.
        return 0 unless "$got->[$i]" eq "$expected->[$i]";
    }
    return 1;
}

sub check {
    my ($c, $array, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::sort_array($array); 1 }) {
        my $error = $@;
        chomp $error;
        fail("case $c: died with '$error', expected " . show($expected));
        return;
    }
    if (!same_list($got, $expected)) {
        fail("case $c: got " . show($got) . ", expected " . show($expected));
    }
    return;
}
