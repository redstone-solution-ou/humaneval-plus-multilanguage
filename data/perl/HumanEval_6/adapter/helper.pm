sub format_value {
    my ($value) = @_;
    return 'undef' unless defined $value;
    return '[' . join(', ', map { format_value($_) } @$value) . ']'
        if ref($value) eq 'ARRAY';
    return "$value";
}

sub same_ints {
    my ($got, $expected) = @_;
    return 0 unless ref($got) eq 'ARRAY';
    return 0 unless @$got == @$expected;
    for my $i (0 .. $#$expected) {
        my $item = $got->[$i];
        return 0 unless defined $item && !ref($item);
        return 0 unless $item =~ /\A-?[0-9]+\z/;
        return 0 unless $item == $expected->[$i];
    }
    return 1;
}

sub check {
    my ($c, $paren_string, $expected) = @_;
    my $got;
    my $ok = eval { $got = Solution::parse_nested_parens($paren_string); 1 };
    if (!$ok) {
        my $error = $@;
        chomp $error;
        fail("case $c: died: $error, expected " . format_value($expected));
        return;
    }
    if (!same_ints($got, $expected)) {
        fail("case $c: got " . format_value($got) . ", expected " . format_value($expected));
    }
    return;
}
