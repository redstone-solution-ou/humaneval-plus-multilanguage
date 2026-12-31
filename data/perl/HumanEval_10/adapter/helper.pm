sub show {
    my ($value) = @_;
    return 'undef' if !defined $value;
    return 'a reference (' . ref($value) . ')' if ref $value;
    my $text = $value;
    $text =~ s/([^\x20-\x7e]|["\\\$\@])/sprintf('\\x{%x}', ord($1))/ge;
    return qq{"$text"};
}

sub check {
    my ($c, $string, $expected) = @_;
    my $result = eval { Solution::make_palindrome($string) };
    if (my $error = $@) {
        fail("case $c: died: $error");
        return;
    }
    if (!defined $result || ref $result || $result ne $expected) {
        fail("case $c: got " . show($result) . ", expected " . show($expected));
    }
    return;
}
