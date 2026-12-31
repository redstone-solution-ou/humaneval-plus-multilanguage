use Math::BigInt;

sub format_value {
    my ($value) = @_;
    return 'undef' unless defined $value;
    return '[' . join(', ', map { format_value($_) } @$value) . ']'
        if ref($value) eq 'ARRAY';
    return "$value";
}

sub same_counts {
    my ($got, $expected) = @_;
    return 0 unless ref($got) eq 'ARRAY' && @$got == @$expected;
    for my $i (0 .. $#$expected) {
        return 0 unless defined $got->[$i] && "$got->[$i]" eq "$expected->[$i]";
    }
    return 1;
}

sub check {
    my ($c, $num, $expected) = @_;
    my $got = Solution::even_odd_count($num);
    return if same_counts($got, $expected);
    fail("case $c: got " . format_value($got) . ", expected " . format_value($expected));
    return;
}
