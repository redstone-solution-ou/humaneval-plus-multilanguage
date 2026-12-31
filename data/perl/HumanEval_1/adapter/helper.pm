sub show_value {
    my ($value) = @_;
    return 'undef' unless defined $value;
    if (ref $value eq 'ARRAY') {
        return '[' . join(', ', map { show_value($_) } @$value) . ']';
    }
    return "$value" if ref $value;
    return "\"$value\"";
}

sub same_strings {
    my ($got, $expected) = @_;
    return 0 unless ref $got eq 'ARRAY';
    return 0 unless @$got == @$expected;
    for my $i (0 .. $#$expected) {
        return 0 if !defined $got->[$i] || ref $got->[$i];
        return 0 if $got->[$i] ne $expected->[$i];
    }
    return 1;
}

sub check {
    my ($c, $paren_string, $expected) = @_;
    my $got = eval { Solution::separate_paren_groups($paren_string) };
    if (my $error = $@) {
        fail("case $c: died: $error, expected " . show_value($expected));
        return;
    }
    if (!same_strings($got, $expected)) {
        fail("case $c: got " . show_value($got) . ", expected " . show_value($expected));
    }
    return;
}
