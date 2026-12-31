sub show_bool {
    my ($value) = @_;
    return $value ? "true" : "false";
}

sub check {
    my ($c, $text, $expected) = @_;
    my $result = Solution::is_palindrome($text);
    if (!!$result ne !!$expected) {
        fail("case $c: got " . show_bool($result) . ", expected " . show_bool($expected));
    }
    return;
}
