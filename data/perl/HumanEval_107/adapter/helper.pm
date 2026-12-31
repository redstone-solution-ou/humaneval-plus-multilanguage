sub show {
    my ($v) = @_;
    return 'undef' if !defined $v;
    return '[' . join(', ', map { show($_) } @$v) . ']' if ref($v) eq 'ARRAY';
    return "$v";
}

sub same_ints {
    my ($got, $expected) = @_;
    return 0 if ref($got) ne 'ARRAY' || @$got != @$expected;
    for my $i (0 .. $#$expected) {
        return 0 if !defined $got->[$i] || $got->[$i] ne $expected->[$i];
    }
    return 1;
}

sub check {
    my ($c, $n, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::even_odd_palindrome($n); 1 }) {
        my $err = $@;
        chomp $err;
        fail("case $c: died with '$err', expected " . show($expected));
        return;
    }
    if (!same_ints($got, $expected)) {
        fail("case $c: got " . show($got) . ", expected " . show($expected));
    }
    return;
}
