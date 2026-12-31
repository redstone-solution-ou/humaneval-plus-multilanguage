sub show {
    my ($value) = @_;
    return 'undef' unless defined $value;
    return 'a reference (' . ref($value) . ')' if ref $value;
    my $text = join '', map {
        my $n = ord $_;
        $n >= 0x20 && $n < 0x7f && $_ ne '"' && $_ ne '\\'
            ? $_
            : sprintf('\\x{%x}', $n)
    } split //, $value;
    return '"' . $text . '"';
}

sub check {
    my ($c, $strings, $expected) = @_;
    my $result = eval { Solution::concatenate($strings) };
    if (my $error = $@) {
        $error = show("$error");
        fail("case $c: died with $error, expected " . show($expected));
        return;
    }
    if (!defined $result || ref $result || $result ne $expected) {
        fail("case $c: got " . show($result) . ", expected " . show($expected));
    }
    return;
}
