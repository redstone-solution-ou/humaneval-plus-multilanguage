sub format_value {
    my ($v) = @_;
    return 'undef' unless defined $v;
    return '[' . join(', ', map { format_value($_) } @$v) . ']' if ref($v) eq 'ARRAY';
    return "$v";
}

sub same_items {
    my ($got, $expected) = @_;
    return 0 unless ref($got) eq 'ARRAY' && @$got == @$expected;
    for my $i (0 .. $#$expected) {
        my ($g, $e) = ($got->[$i], $expected->[$i]);
        if (defined $e) {
            return 0 unless defined $g && !ref($g) && $g eq $e;
        }
        else {
            return 0 if defined $g;
        }
    }
    return 1;
}

sub check {
    my ($c, $lst, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::largest_smallest_integers($lst); 1 }) {
        my $err = $@;
        chomp $err;
        fail("case $c: died with: $err, expected " . format_value($expected));
        return;
    }
    if (!same_items($got, $expected)) {
        fail("case $c: got " . format_value($got) . ", expected " . format_value($expected));
    }
    return;
}
