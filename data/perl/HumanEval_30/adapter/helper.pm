use Scalar::Util ();

sub format_value {
    my ($v) = @_;
    return 'undef' unless defined $v;
    return '[' . join(', ', map { format_value($_) } @$v) . ']' if ref($v) eq 'ARRAY';
    return "$v";
}

# $approx is true when the expected list holds floats.
sub same_numbers {
    my ($got, $expected, $approx) = @_;
    return 0 unless ref($got) eq 'ARRAY' && @$got == @$expected;
    for my $i (0 .. $#$expected) {
        my ($g, $e) = ($got->[$i], $expected->[$i]);
        return 0 unless defined $g && !ref($g) && Scalar::Util::looks_like_number($g);
        if ($approx) {
            return 0 unless abs($g - $e) <= 1e-06 + 1e-7 * abs($e);
        }
        else {
            return 0 unless $g == $e;
        }
    }
    return 1;
}

sub check {
    my ($c, $numbers, $expected, $approx) = @_;
    my $got;
    if (!eval { $got = Solution::get_positive($numbers); 1 }) {
        my $error = $@;
        chomp $error;
        fail("case $c: died: $error, expected " . format_value($expected));
        return;
    }
    if (!same_numbers($got, $expected, $approx)) {
        fail("case $c: got " . format_value($got) . ", expected " . format_value($expected));
    }
    return;
}
