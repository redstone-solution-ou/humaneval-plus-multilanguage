sub show {
    my ($value) = @_;
    return 'undef' if !defined $value;
    my $text = "$value";
    $text =~ s/([^\x20-\x7e]|["\\])/sprintf('\\x{%x}', ord($1))/ge;
    return ref($value) ? "reference $text" : "\"$text\"";
}

sub check {
    my ($c, $class_name, $extensions, $expected) = @_;
    my $result;
    if (!eval { $result = Solution::strongest_extension($class_name, $extensions); 1 }) {
        my $error = show($@);
        fail("case $c: died with $error, expected " . show($expected));
        return;
    }
    if (!defined $result || ref($result) || $result ne $expected) {
        fail("case $c: got " . show($result) . ", expected " . show($expected));
    }
    return;
}
