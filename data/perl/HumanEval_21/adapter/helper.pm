use Scalar::Util qw(looks_like_number);

sub show {
    my ($v) = @_;
    return 'undef' unless defined $v;
    return '[' . join(', ', map { show($_) } @$v) . ']' if ref($v) eq 'ARRAY';
    return "$v" if ref($v) || !looks_like_number($v);
    return sprintf('%.17g', $v);
}

sub close_enough {
    my ($got, $expected) = @_;
    return 0 if !defined $got || ref($got) || !looks_like_number($got);
    return 1 if $got == $expected;
    return abs($got - $expected) <= 1e-06 + 1e-7 * abs($expected);
}

sub same_floats {
    my ($got, $expected) = @_;
    return 0 unless ref($got) eq 'ARRAY' && @$got == @$expected;
    for my $i (0 .. $#$expected) {
        return 0 unless close_enough($got->[$i], $expected->[$i]);
    }
    return 1;
}

sub check {
    my ($c, $numbers, $expected) = @_;
    my $input = show($numbers);
    my $got = eval { Solution::rescale_to_unit($numbers) };
    if (my $err = $@) {
        chomp $err;
        fail("case $c: rescale_to_unit($input) died: $err, expected " . show($expected));
        return;
    }
    if (!same_floats($got, $expected)) {
        fail("case $c: rescale_to_unit($input) returned " . show($got) . ", expected " . show($expected));
    }
    return;
}
