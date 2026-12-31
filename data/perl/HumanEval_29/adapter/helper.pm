use Data::Dumper ();

# Formats a value on one line, with escapes for the non-ASCII characters.
sub show {
    my ($value) = @_;
    local $Data::Dumper::Terse  = 1;
    local $Data::Dumper::Indent = 0;
    local $Data::Dumper::Useqq  = 1;
    return Data::Dumper::Dumper($value);
}

# Compares a result with the expected array of strings, exactly.
sub same_strings {
    my ($got, $expected) = @_;
    return 0 if ref($got) ne 'ARRAY';
    return 0 if @$got != @$expected;
    for my $i (0 .. $#$expected) {
        return 0 if !defined $got->[$i] || ref $got->[$i];
        return 0 if $got->[$i] ne $expected->[$i];
    }
    return 1;
}

sub check {
    my ($c, $strings, $prefix, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::filter_by_prefix($strings, $prefix); 1 }) {
        my $error = $@;
        fail("case $c: died with " . show("$error") . ", expected " . show($expected));
        return;
    }
    if (!same_strings($got, $expected)) {
        fail("case $c: got " . show($got) . ", expected " . show($expected));
    }
    return;
}
