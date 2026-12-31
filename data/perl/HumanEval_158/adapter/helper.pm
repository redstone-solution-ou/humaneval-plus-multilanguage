sub show {
    my ($value) = @_;
    return 'undef' unless defined $value;
    my $text = "$value";
    $text =~ s/([^\x20-\x7e]|["\\])/sprintf('\\x{%x}', ord($1))/ge;
    return "\"$text\"";
}

sub check {
    my ($c, $words, $expected) = @_;
    my $result;
    if (!eval { $result = Solution::find_max($words); 1 }) {
        my $error = show($@);
        fail("case $c: died with $error, expected " . show($expected));
        return;
    }
    if (!defined $result || ref $result || $result ne $expected) {
        fail("case $c: got " . show($result) . ", expected " . show($expected));
    }
    return;
}
