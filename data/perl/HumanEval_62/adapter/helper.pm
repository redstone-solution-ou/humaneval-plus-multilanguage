use Scalar::Util ();

sub show {
    my ($v) = @_;
    return 'undef' unless defined $v;
    return '[' . join(', ', map { show($_) } @$v) . ']' if ref($v) eq 'ARRAY';
    return "$v";
}

sub same_number {
    my ($got, $want) = @_;
    return 0 unless defined $got && !ref($got) && Scalar::Util::looks_like_number($got);
    return 1 if $got == $want;
    return abs($got - $want) <= 1e-06 + 1e-7 * abs($want) ? 1 : 0;
}

sub same_list {
    my ($got, $want) = @_;
    return 0 unless ref($got) eq 'ARRAY' && @$got == @$want;
    for my $i (0 .. $#{$want}) {
        return 0 unless same_number($got->[$i], $want->[$i]);
    }
    return 1;
}

sub check {
    my ($c, $xs, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::derivative($xs); 1 }) {
        my $err = $@;
        chomp $err;
        fail("case $c: died with: $err, expected " . show($expected));
        return;
    }
    if (!same_list($got, $expected)) {
        fail("case $c: got " . show($got) . ", expected " . show($expected));
    }
    return;
}
