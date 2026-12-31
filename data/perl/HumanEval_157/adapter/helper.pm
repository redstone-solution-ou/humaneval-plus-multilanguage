sub bool_name {
    my ($value) = @_;
    return $value ? "true" : "false";
}

sub check {
    my ($c, $side1, $side2, $side3, $expected) = @_;
    my $result = Solution::right_angle_triangle($side1, $side2, $side3);
    my $got  = bool_name($result);
    my $want = bool_name($expected);
    if ($got ne $want) {
        fail("case $c: right_angle_triangle($side1, $side2, $side3) returned $got, expected $want");
    }
    return;
}
