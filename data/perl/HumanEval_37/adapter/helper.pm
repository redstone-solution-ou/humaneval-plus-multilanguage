use Scalar::Util ();

sub format_value {
    my ($value) = @_;
    return 'undef' if !defined $value;
    return '[' . join(', ', map { format_value($_) } @$value) . ']'
        if ref $value eq 'ARRAY';
    return Scalar::Util::looks_like_number($value) && !ref $value
        ? sprintf('%.17g', $value)
        : "'$value'";
}

sub same_numbers {
    my ($got, $expected) = @_;
    return 0 if ref $got ne 'ARRAY' || @$got != @$expected;
    for my $i (0 .. $#$expected) {
        my ($x, $y) = ($got->[$i], $expected->[$i]);
        return 0 if !defined $x || ref $x || !Scalar::Util::looks_like_number($x);
        return 0 if !(abs($x - $y) <= 1e-06 + 1e-7 * abs($y));
    }
    return 1;
}

sub check {
    my ($c, $list, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::sort_even($list); 1 }) {
        my $error = $@;
        chomp $error;
        fail("case $c: died with: $error, expected " . format_value($expected));
        return;
    }
    if (!same_numbers($got, $expected)) {
        fail("case $c: got " . format_value($got) . ', expected ' . format_value($expected));
    }
    return;
}
