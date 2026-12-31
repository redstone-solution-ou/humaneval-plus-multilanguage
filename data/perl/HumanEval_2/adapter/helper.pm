use Scalar::Util ();

sub show {
    my ($value) = @_;
    return 'undef' if !defined $value;
    return "$value" if ref $value;
    return sprintf('%.17g', $value) if Scalar::Util::looks_like_number($value);
    return "\"$value\"";
}

sub close_enough {
    my ($got, $expected) = @_;
    return 0 if !defined $got || ref $got;
    return 0 if !Scalar::Util::looks_like_number($got);
    return 1 if $got == $expected;
    return abs($got - $expected) <= 1e-06 + 1e-7 * abs($expected) ? 1 : 0;
}

sub check {
    my ($c, $number, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::truncate_number($number); 1 }) {
        my $error = $@;
        chomp $error;
        fail("case $c: died with '$error', expected " . show($expected));
        return;
    }
    if (!close_enough($got, $expected)) {
        fail("case $c: got " . show($got) . ", expected " . show($expected));
    }
    return;
}
