sub show_value {
    my ($value) = @_;
    return 'undef' if !defined $value;
    if (ref($value) eq 'ARRAY') {
        return '[' . join(', ', map { show_value($_) } @$value) . ']';
    }
    my $text = "$value";
    $text =~ s/([\\"\$\@])/\\$1/g;
    $text =~ s/([^\x20-\x7e])/sprintf('\\x{%x}', ord($1))/ge;
    return "\"$text\"";
}

sub same_strings {
    my ($got, $expected) = @_;
    return 0 if ref($got) ne 'ARRAY';
    return 0 if @$got != @$expected;
    for my $i (0 .. $#$expected) {
        return 0 if !defined $got->[$i] || ref($got->[$i]);
        return 0 if $got->[$i] ne $expected->[$i];
    }
    return 1;
}

sub check {
    my ($c, $lst1, $lst2, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::total_match($lst1, $lst2); 1 }) {
        my $error = $@;
        chomp $error;
        fail("case $c: died with " . show_value($error) . ", expected " . show_value($expected));
        return;
    }
    if (!same_strings($got, $expected)) {
        fail("case $c: got " . show_value($got) . ", expected " . show_value($expected));
    }
    return;
}
