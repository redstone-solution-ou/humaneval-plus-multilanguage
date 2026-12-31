sub show {
    my ($value) = @_;
    return 'undef' unless defined $value;
    my $text = "$value";
    $text =~ s/([^\x20-\x7E]|["\\\$\@])/sprintf('\\x{%X}', ord($1))/ge;
    return "\"$text\"";
}

sub check {
    my ($c, $string, $expected) = @_;
    my $result = Solution::flip_case($string);
    if (!defined $result || ref $result || $result ne $expected) {
        fail("case $c: got " . show($result) . ", expected " . show($expected));
    }
    return;
}
