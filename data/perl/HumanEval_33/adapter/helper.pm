use Scalar::Util ();

sub show {
    my ($v) = @_;
    return 'undef' unless defined $v;
    return '[' . join(', ', map { show($_) } @$v) . ']' if ref $v eq 'ARRAY';
    return "$v";
}

sub same_number {
    my ($got, $expected) = @_;
    return 0 if !defined $got || ref $got;
    return 0 unless Scalar::Util::looks_like_number($got);
    return 1 if $got == $expected;
    return abs($got - $expected) <= 1e-06 + 1e-7 * abs($expected) ? 1 : 0;
}

sub same_list {
    my ($got, $expected) = @_;
    return 0 unless ref $got eq 'ARRAY';
    return 0 unless @$got == @$expected;
    for my $i (0 .. $#$expected) {
        return 0 unless same_number($got->[$i], $expected->[$i]);
    }
    return 1;
}

sub check {
    my ($c, $l, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::sort_third($l); 1 }) {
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
