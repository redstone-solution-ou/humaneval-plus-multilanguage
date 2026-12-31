package Solution;

use strict;
use warnings;

# reverse_delete($s, $c)
#
# Given two strings $s and $c, delete all the characters in $s that are equal
# to any character in $c, then check if the resulting string is a palindrome.
# A string is called a palindrome if it reads the same backward as forward.
#
# Returns a reference to a two-element array: the resulting string, and a
# boolean (true or false) for the palindrome check.
#
# Examples:
#   reverse_delete("abcde", "ae")        # returns ["bcd", !!0]   (false)
#   reverse_delete("abcdef", "b")        # returns ["acdef", !!0] (false)
#   reverse_delete("abcdedcba", "ab")    # returns ["cdedc", !!1] (true)
sub reverse_delete {
    my ($s, $c) = @_;
    my %deleted = map { $_ => 1 } split //, $c;
    my $kept = join '', grep { !$deleted{$_} } split //, $s;
    my $is_palindrome = $kept eq scalar reverse($kept);
    return [$kept, $is_palindrome];
}

1;
