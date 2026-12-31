use B ();
use Scalar::Util ();

# True if the number is stored as an integer (an integer literal).
sub is_integer_value {
    my ($value) = @_;
    return B::svref_2object(\$value)->FLAGS & B::SVf_IOK();
}

# Integers are compared exactly, floats with a tolerance.
sub same_number {
    my ($got, $expected) = @_;
    my $exact = is_integer_value($expected);
    return 0 unless defined $got && Scalar::Util::looks_like_number($got);
    return $got == $expected ? 1 : 0 if $exact;
    return abs($got - $expected) <= 1e-06 + 1e-7 * abs($expected) ? 1 : 0;
}

sub same_list {
    my ($got, $expected) = @_;
    return 0 unless ref($got) eq 'ARRAY' && @$got == @$expected;
    for my $i (0 .. $#$expected) {
        return 0 unless same_number($got->[$i], $expected->[$i]);
    }
    return 1;
}

sub show {
    my ($value) = @_;
    return 'undef' unless defined $value;
    return '[' . join(', ', map { show($_) } @$value) . ']' if ref($value) eq 'ARRAY';
    return "$value" if ref($value) || !Scalar::Util::looks_like_number($value);
    return $value == int($value) ? "$value" : sprintf('%.17g', $value);
}

sub check {
    my ($c, $numbers, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::incr_list($numbers); 1 }) {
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
