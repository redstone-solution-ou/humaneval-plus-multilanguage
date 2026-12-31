package Solution;

use strict;
use warnings;

# True if the string has at least one lower case letter and no letter of
# another case.
sub _is_lower {
    my ($s) = @_;
    return $s =~ /\p{Lowercase}/ && $s !~ /[\p{Uppercase}\p{Lt}]/;
}

# True if the string has at least one upper case letter and no letter of
# another case.
sub _is_upper {
    my ($s) = @_;
    return $s =~ /\p{Uppercase}/ && $s !~ /[\p{Lowercase}\p{Lt}]/;
}

# check_dict_case($dict)
#
# Given a hash reference, return true if all of its keys are in lower case
# or all of its keys are in upper case, else return false.
# The function should return false if the given hash is empty.
#
# Hash keys in Perl are always strings. A key counts as lower case (or upper
# case) if it has at least one letter and all of its letters are lower case
# (or upper case); other characters, such as digits and underscores, are
# ignored. So a key without any letter, such as 8, is in neither case.
#
# Examples:
#   check_dict_case({ a => "apple", b => "banana" })                       # true
#   check_dict_case({ a => "apple", A => "banana", B => "banana" })        # false
#   check_dict_case({ a => "apple", 8 => "banana" })                       # false
#   check_dict_case({ Name => "John", Age => "36", City => "Houston" })    # false
#   check_dict_case({ STATE => "NC", ZIP => "12345" })                     # true
sub check_dict_case {
    my ($dict) = @_;
    my @keys = keys %$dict;
    return !!0 unless @keys;

    my $lower = grep { _is_lower($_) } @keys;
    my $upper = grep { _is_upper($_) } @keys;
    return $lower == @keys || $upper == @keys;
}

1;
