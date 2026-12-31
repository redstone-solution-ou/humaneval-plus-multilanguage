sub show {
    my ($value) = @_;
    return 'undef' unless defined $value;
    return ref($value) if ref $value;
    my $text = $value;
    $text =~ s/([^\x20-\x7e]|["\\])/sprintf('\\x{%x}', ord($1))/ge;
    return qq{"$text"};
}

sub check {
    my ($c, $numbers, $expected) = @_;
    my $result = Solution::sort_numbers($numbers);
    if (!defined $result || ref $result || $result ne $expected) {
        fail("case $c: got " . show($result) . ", expected " . show($expected));
    }
    return;
}
