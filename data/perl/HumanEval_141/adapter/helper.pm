sub show_value {
    my ($value) = @_;
    return 'undef' unless defined $value;
    my $text = "$value";
    $text =~ s/([^\x20-\x7e]|["\\\$\@])/sprintf('\\x{%x}', ord($1))/ge;
    return "\"$text\"";
}

sub check {
    my ($c, $file_name, $expected) = @_;
    my $result;
    my $ok = eval { $result = Solution::file_name_check($file_name); 1 };
    if (!$ok) {
        my $error = show_value($@);
        fail("case $c: died with $error, expected " . show_value($expected));
        return;
    }
    if (!defined $result || ref $result || $result ne $expected) {
        fail("case $c: got " . show_value($result) . ", expected " . show_value($expected));
    }
    return;
}
