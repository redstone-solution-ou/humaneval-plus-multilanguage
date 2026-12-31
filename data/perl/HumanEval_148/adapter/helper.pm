sub format_value {
    my ($value) = @_;
    return 'undef' unless defined $value;
    return '[' . join(', ', map { format_value($_) } @$value) . ']'
        if ref($value) eq 'ARRAY';
    my $text = "$value";
    $text =~ s/([^\x20-\x7e]|["\\\$\@])/sprintf('\\x{%x}', ord($1))/ge;
    return "\"$text\"";
}

sub same_strings {
    my ($got, $expected) = @_;
    return 0 unless ref($got) eq 'ARRAY' && @$got == @$expected;
    for my $i (0 .. $#$expected) {
        return 0 if !defined $got->[$i] || ref($got->[$i]);
        return 0 if $got->[$i] ne $expected->[$i];
    }
    return 1;
}

sub check {
    my ($c, $planet1, $planet2, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::bf($planet1, $planet2); 1 }) {
        my $error = $@;
        fail("case $c: died with " . format_value($error)
            . ", expected " . format_value($expected));
        return;
    }
    if (!same_strings($got, $expected)) {
        fail("case $c: got " . format_value($got)
            . ", expected " . format_value($expected));
    }
    return;
}
