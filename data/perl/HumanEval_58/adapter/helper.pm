sub show {
    my ($v) = @_;
    return 'undef' unless defined $v;
    return '[' . join(', ', map { show($_) } @$v) . ']' if ref($v) eq 'ARRAY';
    return "$v";
}

sub same_list {
    my ($got, $expected) = @_;
    return 0 unless ref($got) eq 'ARRAY' && @$got == @$expected;
    for my $i (0 .. $#$expected) {
        my $item = $got->[$i];
        return 0 unless defined $item && !ref($item) && $item eq $expected->[$i];
    }
    return 1;
}

sub check {
    my ($c, $l1, $l2, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::common($l1, $l2); 1 }) {
        my $err = $@;
        chomp $err;
        fail("case $c: died: $err, expected " . show($expected));
        return;
    }
    if (!same_list($got, $expected)) {
        fail("case $c: got " . show($got) . ", expected " . show($expected));
    }
    return;
}
