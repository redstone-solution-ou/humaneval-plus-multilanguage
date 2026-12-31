use Scalar::Util ();

sub format_value {
    my ($v) = @_;
    return 'undef' if !defined $v;
    return '[' . join(', ', map { format_value($_) } @$v) . ']' if ref($v) eq 'ARRAY';
    return "$v";
}

sub same_floats {
    my ($got, $expected) = @_;
    return 0 if ref($got) ne 'ARRAY' || @$got != @$expected;
    for my $i (0 .. $#$expected) {
        my ($g, $e) = ($got->[$i], $expected->[$i]);
        return 0 if !defined $g || !Scalar::Util::looks_like_number($g);
        return 0 if !(abs($g - $e) <= 1e-06 + 1e-7 * abs($e));
    }
    return 1;
}

sub check {
    my ($c, $n, $expected) = @_;
    my $got = Solution::tri($n);
    if (!same_floats($got, $expected)) {
        fail("case $c: got " . format_value($got) . ", expected " . format_value($expected));
    }
    return;
}
