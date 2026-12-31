sub show {
    my ($v) = @_;
    return 'undef' unless defined $v;
    return '[' . join(', ', map { show($_) } @$v) . ']' if ref($v) eq 'ARRAY';
    return "$v";
}

sub same {
    my ($got, $expected) = @_;
    if (ref($expected) eq 'ARRAY') {
        return 0 unless ref($got) eq 'ARRAY' && @$got == @$expected;
        for my $i (0 .. $#$expected) {
            return 0 unless same($got->[$i], $expected->[$i]);
        }
        return 1;
    }
    return (defined($got) && !ref($got) && $got eq $expected) ? 1 : 0;
}

sub check {
    my ($c, $lst, $x, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::get_row($lst, $x); 1 }) {
        my $err = $@;
        chomp $err;
        fail("case $c: died with '$err', expected " . show($expected));
        return;
    }
    if (!same($got, $expected)) {
        fail("case $c: got " . show($got) . ", expected " . show($expected));
    }
    return;
}
