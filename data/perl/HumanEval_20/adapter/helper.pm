use Scalar::Util ();

sub float_close {
    my ($got, $expected) = @_;
    return 0 unless defined $got && Scalar::Util::looks_like_number($got);
    return 1 if $got == $expected;
    return abs($got - $expected) <= 1e-06 + 1e-7 * abs($expected);
}

sub same_floats {
    my ($got, $expected) = @_;
    return 0 unless ref($got) eq 'ARRAY' && @$got == @$expected;
    for my $i (0 .. $#$expected) {
        return 0 unless float_close($got->[$i], $expected->[$i]);
    }
    return 1;
}

sub show {
    my ($value) = @_;
    return 'undef' unless defined $value;
    return '[' . join(', ', map { show($_) } @$value) . ']' if ref($value) eq 'ARRAY';
    return "$value";
}

sub check {
    my ($c, $numbers, $expected) = @_;
    my $got = Solution::find_closest_elements($numbers);
    if (!same_floats($got, $expected)) {
        fail("case $c: got " . show($got) . ", expected " . show($expected));
    }
    return;
}
